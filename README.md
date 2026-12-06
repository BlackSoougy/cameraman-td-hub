# Cameraman TD — hub

One file, no dependencies. Load it in the executor while the game is running:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/BlackSoougy/cameraman-td-hub/main/CTD_Hub.luau"))()
```

## What's inside

- **Lobby / Match / Auto Play / Macros** — the usual automation.
- **Event** — the Turkey event: crate buy/open, event pass tiers, missions.
- **Values** — market prices pulled from
  [cameraman-td.vaultedvaluesx.com](https://cameraman-td.vaultedvaluesx.com/value-list),
  plus price badges and a trade calculator.

## Values tab

Prices are scraped from the value list page. There is no JSON API — the items
live in the Next.js RSC payload, so the hub parses that directly. The list
refreshes on load and every 15 minutes.

The site shows **92 rows**, and the hub reports `91 из 92 строк` on purpose.
The two missing rows are not bugs in the parser:

- one row is `Gems` itself — category `Gems`, `rawValues: {}`, no image. It is
  the currency listed as an item, with no price of its own;
- one row is a case-duplicate: `Chocolate Tv Man` (Value 65) and
  `Chocolate TV Man` (empty). They collapse to the same key, and the priced one
  wins.

Every unit card in inventories and trades gets a small badge in its top-left
corner:

```
V 14000      full value, no abbreviation
G 9000       gem value
D 7          demand
```

Three other states:

- `нихуя не стоят` — the unit is on the list but the site never priced it
  (all the commons: Cameraman, Speakerman, TV Man, …).
- `?` — the unit is not on the site at all.
- no badge — the card could not be identified.

In a trade a panel appears in the top-right corner with `You / Them / Diff`
for both Value and Gem, including the gem boxes, and a line saying whether you
are overpaying or winning.

Unit identification goes by `TroopIcon` asset id, so it works on the other
player's side too — their cards have no name label. Names on the site and in
the game differ for a few units (`Glitch Cameraman` is `Glitch plungerman`
there, `Upgraded Brute Prototype` is `large prototype titan`); those pairs were
found by comparing the icons themselves and are listed in `NAME_ALIAS`.

`CTD_Values.luau` is the same value engine as a standalone script, useful for
testing without the hub's automation.

## Auto trader

Accepts a trade only when your profit clears a threshold, and refuses everything
else. Off by default, and `Live` is off by default too — in that state it
decides and reports without touching a button.

**Require** picks which number has to clear its minimum. Exactly one mode runs,
so there is no ambiguity about what wins:

| mode | accepts when |
|---|---|
| `Percent` | `(received − given) / given * 100 >= Min Profit %` |
| `Value` | `received − given >= Min Profit Value` |
| `Gems` | `gems received − gems given >= Min Profit Gems` |
| `Value + Gems` | both of the above |

- **Min Profit %** — `+20` means you must receive 20% more Value than you hand
  over. Giving nothing and receiving a unit counts as infinitely good, not as a
  division by zero.
- **Min Profit Value** — flat Value you must be up by. `0` refuses only actual
  losses.
- **Min Profit Gems** — flat gem amount. Used by `Gems` and `Value + Gems`.
- **Decline When Worse** — if the offer drops below the threshold after you
  already pressed Accept, un-ready it.
- **Block Unpriced Units** — refuse trades containing units missing from the
  price list entirely (badge shows `?`).

### More profit is never rejected

Every mode compares with `>=` against a diff computed as `received − given`, so
a larger profit can only move a trade toward acceptance. That property is
tested, not assumed: the decision lives in a pure `evaluate(yourV, theirV,
yourG, theirG, cfg)` function, exported on `getgenv().CTDValues`, and a sweep of
~30 000 combinations across seven threshold settings reports zero cases where an
accepted offer is rejected after the profit grows.

### Gems have no rate

The site does not publish a gem rate. Its `Gems` entry is an empty catalog row —
no Value, no Gem Value, no image — so there is nothing to convert with. The hub
therefore **never converts gems into Value**. They are compared as their own
number, in gem units, and only in the modes that ask for it.

If you want to know what a gem is roughly worth, the site's `Gem Value` column
implies it — divide an item's Value by its Gem Value — but that ratio swings from
1.13 (Overcharged Titan Speakerman) to 3.75 (Turkey Crate), so it is a spread,
not a rate. That is exactly why the hub does not bake it in.

## Trade hunter

The hunter drives the whole exchange instead of waiting to be asked. Turn on
**Hunt Trades** and it walks the server by itself:

1. picks a player it has not bothered in the last five minutes,
2. sends `TradeSendRequest:FireServer(name)`,
3. waits for a **server** trade to exist, not just the local window,
4. puts **everything you own** into your half of the offer,
5. as the other side adds things, **takes units back** until the trade clears
   your profit threshold,
6. keeps the trade only if it does — otherwise it declines and moves on.

Controls: **Give Up To (Value)** caps the total Value it may put up (`0` = no
cap), **Units Per Offer** caps the count (`0` = everything), **Empty Timeout** is
how long it tolerates the other side putting nothing, **Max Requests** is a hard
cap for the session.

### Trimming instead of picking

Offering everything and then removing is the point: the bot cannot know what the
other player wants, so it shows the whole inventory and lets them choose. Once
they have put something up, the offer is cut down until

```
your side value <= their side value / (1 + Min Profit %)
```

which is the same threshold the accept decision uses, just solved for your side.
In `Value` mode the cap is `their value − Min Profit Value`. In `Gems` mode there
is no value cap and nothing is trimmed.

The cut is greedy: it removes the most expensive unit whose removal does **not**
push you under the cap (so it never gives away more than the deal requires), and
falls back to the cheapest unit when no such unit exists. One unit per tick, so
every step is re-measured against a fresh sum rather than a stale one.

Because the cap is derived from the decision threshold, the trimmed offer is
guaranteed to pass it. That property is tested: 105 combinations of mode,
threshold and counterpart value, checking that the cap is accepted and anything
above it is refused — zero mismatches.

Two behaviours worth knowing:

- **Units outside the price list are never offered.** Their value is unknown, so
  offering one could hand over something valuable for nothing — and it would
  also understate your side of the maths.
- **The local window is not the trade.** `TradeSendRequest` opens the window
  immediately, but the server only creates the trade when the other player
  accepts. Until `TradeState` arrives, `TradeAddItem` and `TradeSetCurrency`
  return `false`. The hunter therefore waits on the state stream and gives up
  after `huntWait` seconds instead of sitting in a phantom window.

### Checks before every action

Nothing is accepted on faith. In order:

1. **Price list loaded.** With `DB.count == 0` the bot refuses to trade at all —
   an empty price list would make any offer look profitable.
2. **Window matches the server.** The number of cards in each half of the window
   is compared with the item count in `TradeState`. They disagree → the window is
   showing something the server does not have (this happened for real: cards on
   screen, `Items = {}` on the server) → wait, do not press. Toggle **Strict
   Verify** off only if it reports `desync` while the offers visibly match.
3. **No unknown units.** While hunting, a unit missing from the price list blocks
   the trade outright — its value cannot be checked, so it cannot be trusted on
   either side.
4. **Final re-check at `CONFIRM`.** The offer is locked at that point, but the
   profit is recomputed one last time. If it no longer clears the threshold the
   bot presses Decline instead of Confirm.

### What is verified and what is not

Confirmed live: the request call, the request cap, target selection, the whole
`OPEN → CONFIRM → countdown` accept path, and the profit maths (including a
30 000-case monotonicity sweep).

Not confirmed live: actually putting a unit into your own half. The hunter uses
the same `Activated` handler the game's own inventory card uses, and falls back
to `TradeAddItem:InvokeServer(uuid)`, but verifying either needs a second player
who accepts the request — something that cannot be staged alone. Treat the first
run as a test: watch `Hunter` in the Values tab and check that your side fills.

### The trade protocol

The button is a single control whose caption changes, so timing matters:

1. `Accept` — sets `Accepted=true`, caption becomes `Confirm`.
2. Both sides accepted — the server moves `State` to `CONFIRM`.
3. `Confirm` — sets `Confirmed=true`, `Deadline` is set and a 5 s countdown
   runs (`TradeCountdown`, "This trade is completing!").
4. Countdown ends — `State` becomes `PROCESSING` ("Saving trade...").

Pressing the same phase twice un-readies you and the trade falls apart, so the
auto trader drives off `TradeState` (authoritative: `State`, `Accepted`,
`Confirmed`, `CurrencyToGive`, `Deadline`, `Locked`, `Cancelled`, and reasons
like `STALE_OFFER` / `EMPTY_TRADE`), not off pixels or a timer. The GUI is used
for one thing only: firing the button.

Two quirks worth knowing:

- The button has two `Activated` connections; firing them both at once
  (`firesignal`) loses the real handler in the debounce. They are fired one at a
  time with a small gap.
- When the offer changes after you accepted, the game pops "The offer changed.
  Review it before confirming again." The server also resets `Accepted`, so the
  bot simply re-evaluates and re-accepts — no need to touch that dialog.

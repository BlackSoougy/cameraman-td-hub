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

Accepts a trade only when your net result is at or above a threshold, and
refuses everything else. Off by default, and `Live` is off by default too — in
that state it decides and reports without touching a button.

- **Min Profit (Value)** — accept only if `received − given >= this`. `0` means
  any trade that is not a loss.
- **Gem Rate (Value per gem)** — how much Value one gem counts as. `0` takes the
  derived median from the site's own Value/Gem column (~1.79, printed in the
  Price List line). See *Gems* below — there is no published rate.
- **Count Gems** — score the gems in the offer or ignore them entirely.
- **Decline When Worse** — if the offer drops below the threshold after you
  already pressed Accept, un-ready it.
- **Block Unpriced Units** — refuse trades containing units that are missing
  from the price list entirely (badge shows `?`).

### Gems

Gems are a real currency in the trade, not a UI decoration: the server sends
`CurrencyToGive` per side in `TradeState`, and the game exposes
`RemoteFunction.TradeSetCurrency`.

**The site publishes no gem rate.** Its own `Gems` entry is an empty catalog
row — no Value, no Gem Value, no image — so there is nothing official to read.
What the site does give is a `Gem Value` column: what each item costs in gems.
Dividing that item's Value by its Gem Value gives an *implied* rate, and it is
not flat:

| item | Value | Gems | implied |
|---|---|---|---|
| Turkey Crate | 75 | 20 | 3.75 |
| Prototype Duo | 300 | 100 | 3.00 |
| Chaos cameraman | 7000 | 3800 | 1.84 |
| Overcharged Titan Speakerman | 22000 | 19500 | 1.13 |

The hub uses the **median of those 42 ratios (~1.79)** as a default and says so
in the Price List line (`gem=1.79V`). It is a derived number, not a published
one — override it with whatever you actually get for gems, or turn
**Count Gems** off and score unit values only.

Counting gems 1:1 with Value would overvalue every offer by roughly 80%.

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

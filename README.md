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

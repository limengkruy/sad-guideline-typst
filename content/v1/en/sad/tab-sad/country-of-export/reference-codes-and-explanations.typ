#strong[15 - Country of Export] uses the international ISO 3166-1 alpha-2 two-letter country code standard maintained in the GDCE ASYCUDA World reference database.

=== Representative ISO 3166-1 Alpha-2 Codes (`Country of Export Code (15a)` & `Country of Export Name`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Country of Export Code (15a)], [Country of Export Name], [Typical Usage in Box 15],),
    table.hline(),
    [`KH`], [`Cambodia`], [#strong[Mandatory] for all export declarations (`EX 1`, `EX 2`, `EX 3`) dispatched from Cambodia.],
    [`CN`], [`China`], [Imports dispatched from ports/airports in China.],
    [`VN`], [`Viet Nam`], [Imports dispatched from Vietnam by land, river, sea, or air.],
    [`TH`], [`Thailand`], [Imports dispatched from Thailand by land, rail, sea, or air.],
    [`SG`], [`Singapore`], [Imports exported from distribution centers or suppliers in Singapore.],
    [`JP`], [`Japan`], [Imports dispatched from Japan (even if transshipped via a third hub such as `SG`).],
    [`KR`], [`Korea, Republic of`], [Imports dispatched from the Republic of Korea.],
    [`MY`], [`Malaysia`], [Imports dispatched from Malaysia.],
    [`ID`], [`Indonesia`], [Imports dispatched from Indonesia.],
    [`US`], [`United States`], [Imports dispatched from the United States.],
    [`DE`], [`Germany`], [Imports dispatched from Germany.],
  )]
  , kind: table
  )

#emph[\(Note: Always select the active 2-letter ISO code in `Country of Export Code (15a)` so that `Country of Export Name` auto-populates with the exact system string.)]

=== Export Region Code (`Export Region Code`)
- Left blank (`""`) for standard import and export declarations unless a specific regional sub-code is required by GDCE instructions.

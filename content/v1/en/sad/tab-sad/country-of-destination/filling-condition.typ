The completion of the three sub-fields in #strong[17 - Country of Destination] depends on the declaration model (`1 - Declaration`) and whether regional sub-coding applies:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Country of Destination Name]], [Mandatory (M)], [Auto-populated / Read-only], [Automatically populated by ASYCUDA World with the full English country name corresponding to the 2-letter code selected in #strong[Country of Destination Code (17a)].],
    [#strong[Country of Destination Code (17a)]], [Mandatory (M)], [Dropdown selection / Manual entry], [Required for all import (`IM`), export (`EX`), and transit (`TT`/`TR` / `IM 8`) declarations. For imports into Cambodia (`IM 4`--`IM 7`), defaults to or must be set to `"KH"`. For exports (`EX`) and outward international transit, must be set to the 2-letter ISO code of the final country of destination.],
    [#strong[Destination Region Code]], [Optional (O) / Conditional (C)], [Dropdown selection / Manual entry], [Optional sub-field completed only when a specific provincial, state, or regional destination code is required by GDCE administrative instructions; ordinarily left blank (`""`) in standard declarations.],
  )]
  , kind: table
  )

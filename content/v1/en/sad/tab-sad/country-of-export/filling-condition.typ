In ASYCUDA World, #strong[Country of Export Code (15a)] and #strong[Country of Export Name] are mandatory on all import, export, and transit declarations, while #strong[Export Region Code] is optional/conditional.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Country of Export Name]], [Mandatory (M)], [Auto-populated (Read-only)], [Automatically displayed by ASYCUDA World based on the two-letter ISO code selected in #strong[Country of Export Code (15a)].],
    [#strong[Country of Export Code (15a)]], [Mandatory (M)], [Dropdown selection], [Required for all import (`IM`), export (`EX`), and transit (`TT`) declarations. For imports, select the 2-letter ISO code of the foreign country from which the goods were exported to Cambodia. For exports from Cambodia (`EX`), select or confirm `KH` (Cambodia).],
    [#strong[Export Region Code]], [Optional / Conditional (C)], [Dropdown selection / Manual entry], [Used only when a sub-national administrative region, province, or state code within the exporting country is required by GDCE statistical or border-trade procedures. Leave blank (`""`) for standard declarations.],
  )]
  , kind: table
  )

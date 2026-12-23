Both fields in #strong[29 - Office of Entry/Exit] are mandatory across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) declarations:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Office of Entry/Exit Code]], [Mandatory (M)], [Dropdown selection / Manual entry], [Required for all SAD declarations. Identifies the border customs office of physical arrival into Cambodia (for `IM` and inward transit) or physical departure from Cambodia (for `EX` and outward transit).],
    [#strong[Office of Entry/Exit Name]], [Mandatory (M)], [Auto-populated / Read-only], [Automatically populated by ASYCUDA World with the official customs office name corresponding to the code selected in #strong[Office of Entry/Exit Code].],
  )]
  , kind: table
  )

Even in domestic transfers between two Special Economic Zones (`SEZ`) or bonded warehouses (`IM 7`), declarants must select the applicable supervising customs office code in accordance with GDCE administrative instructions for that regime.

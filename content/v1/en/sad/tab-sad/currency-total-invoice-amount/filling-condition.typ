#strong[22 - Currency and Total Invoice Amount] is mandatory for all import, export, and transit declarations where goods have a declared commercial or customs value.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Invoice Currency Code (Sub-box 1)]], [Mandatory (M)], [Dropdown selection], [Required for all import (`IM`), export (`EX`), and transit (`TT`) declarations. Specifies the 3-letter ISO 4217 currency code of the commercial invoice (e.g., `USD`, `EUR`, `CNY`, `THB`, `JPY`, `SGD`, `KHR`).],
    [#strong[Total Commercial Invoice Amount (Sub-box 2)]], [Mandatory (M)], [Manual entry / Auto-populated (Calculated from Valuation Note)], [Required for all declarations. Records the total commercial invoice amount in the currency specified in Sub-box 1, which must equal the sum of all item prices in Box 42 (`Item Price`).],
  )]
  , kind: table
  )

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Supplementary Unit Code]], [#strong[Auto-populated (Conditional on Box 33)]], [Automatically populated by ASYCUDA World whenever the 8-digit HS code in Box 33 specifies a supplementary unit in the Cambodia Customs Tariff (e.g., `U`, `LTR`, `MTK`, `PR`, `KWH`). Left blank `""` when the tariff line only requires weight in kilograms (`KGM`, which is already declared in Box 38).],
    [#strong[Supplementary Unit Quantity]], [#strong[Mandatory when Supplementary Unit Code is present]], [Strictly mandatory whenever #strong[Supplementary Unit Code] is populated for the item. Must be left blank or `0` only when no supplementary unit applies to the HS code.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[Tariff Lines Requiring Unit/Piece Count (`U` / `NMB`):]
  - For machinery, electronics, appliances, motor vehicles, motorcycles, garments, and livestock (Chapters 1, 61--62, 84--85, 87, etc.), ASYCUDA World populates `U` (or `NMB`) in #strong[Supplementary Unit Code]. The declarant must enter the exact total number of individual pieces/units in #strong[Supplementary Unit Quantity] (e.g., `500` laptops, `1` passenger car, `12000` T-shirts).
+ #strong[Tariff Lines Requiring Volume in Liters (`LTR`):]
  - For beverages, spirits, and liquid petroleum products (Chapters 22 and 27), ASYCUDA World populates `LTR` in #strong[Supplementary Unit Code]. The declarant must enter the exact volume in liters in #strong[Supplementary Unit Quantity] (e.g., `24000.0` liters).
+ #strong[Tariff Lines Requiring Weight Only (`KGM`):]
  - For bulk agricultural goods, chemicals, plastics, base metals, and other weight-based commodities where the tariff schedule lists `kg` (`KGM`) as the sole unit of quantity, Box 38 (#strong[38 - Net Mass (kg)]) satisfies the requirement and Box 41 is not required.

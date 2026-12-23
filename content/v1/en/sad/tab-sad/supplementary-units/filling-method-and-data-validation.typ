=== Step-by-Step Filling Method
+ #strong[Supplementary Unit Code:]
  - Upon entering the 8-digit HS code in Box 33 (#strong[33 - Commodity Code (HS)]), check #strong[Supplementary Unit Code] in Box 41.
  - If the tariff line requires a supplementary unit (such as `U` for units/items, `LTR` for liters, `MTK` for square meters, `PR` for pairs), ASYCUDA World automatically displays that unit code in #strong[Supplementary Unit Code].
+ #strong[Supplementary Unit Quantity:]
  - Verify the commercial invoice and packing list to determine the exact quantity of the item expressed in the required supplementary unit.
  - If the commercial invoice uses a different commercial packaging unit (e.g., `100 Dozens` of shirts when Box 41 requires `U` pieces, or `1,000 Cases × 24 Cans × 330 ml` when Box 41 requires `LTR`), convert the commercial quantity into the exact standard unit required by #strong[Supplementary Unit Code]:
    - `100 Dozens` $times 12 = 1\,200 upright(" U")$
    - `1,000 Cases` $times 24 times 0.33 upright(" L") = 7\,920.0 upright(" LTR")$
  - Enter the converted numeric value in #strong[Supplementary Unit Quantity].

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Precision], [Validation Rule],),
    table.hline(),
    [#strong[Supplementary Unit Code]], [`text`], [1 to 3 uppercase alphanumeric characters (`U`, `NMB`, `LTR`, `MTK`, `MTQ`, `PR`, `2U`, `KWH`, `CTM`)], [Auto-populated from the Cambodia Customs Tariff Reference Table (`TAR.TAB`) based on Box 33.],
    [#strong[Supplementary Unit Quantity]], [`number`], [Positive number (`> 0`), integer for discrete units (`U`, `PR`) or decimal up to 3 places for continuous units (`LTR`, `MTK`, `KWH`)], [Mandatory and must be strictly greater than `0` (`> 0`) whenever #strong[Supplementary Unit Code] is non-empty.],
  )]
  , kind: table
  )

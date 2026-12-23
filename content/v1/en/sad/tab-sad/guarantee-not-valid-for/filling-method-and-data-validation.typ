=== Step-by-Step Filling Method
+ #strong[Check Whether the Declaration Is a Customs Transit SAD (`IM 8` / `TR 8`):]
  - If the declaration is not a transit declaration (`IM 8` / `TR 8`), leave #strong[Transit Guarantee Type Code] blank `""`.
+ #strong[Select or Enter Transit Guarantee Type Code:]
  - On a transit declaration, select the applicable transit guarantee code or registered transit bond account from the ASYCUDA World dropdown / lookup list (`F9`) in #strong[Transit Guarantee Type Code] (e.g., `1` for Comprehensive Guarantee, `2` for Individual Guarantee, `3` for Cash Deposit, `0` for Guarantee Waiver / Customs Escort, or the specific registered transit bond code such as `TRG-2026-00145`).
  - Verify that the available guarantee balance is sufficient to cover `100%` of the suspended duties and taxes calculated in Box 47 (reflected as `Guarantee Amount (KHR)` in Box B).

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Transit Guarantee Type Code]], [`text`], [0 to 25 uppercase alphanumeric characters], [Mandatory when Box 1 is `IM 8` / `TR 8` (`CPC 8000` in Box 37). Must match an active transit guarantee type code or registered transit bond reference in ASYCUDA World associated with the Principal in Box 50. Left empty `""` on non-transit declarations.],
  )]
  , kind: table
  )

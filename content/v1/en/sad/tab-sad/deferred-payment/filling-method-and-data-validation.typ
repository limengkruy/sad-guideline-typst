=== Step-by-Step Filling Method
+ #strong[Determine the Tax Settlement Mechanism:]
  - Check whether the importer/exporter or customs broker is settling the SAD Assessment Notice via direct per-declaration `e-Payment` (leave Box 48 blank `""`) or via a registered ASYCUDA World Prepayment / Deferred Credit Account.
+ #strong[Select or Enter Deferred / Prepayment Account Reference:]
  - If using a Prepayment or Deferred Payment account, select the active account code from the ASYCUDA World lookup list (`F9`) or type the exact account reference in #strong[Deferred / Prepayment Account Reference] (e.g., `PRE-KH00124588` or `DEF-AEO-2025-012`).
  - Confirm before assessment that the available balance (or unutilized credit guarantee limit) in that account is greater than or equal to the total payable taxes and fees on the declaration.

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Deferred / Prepayment Account Reference]], [`text`], [0 to 25 uppercase alphanumeric characters and hyphens], [Optional (`""` allowed). When entered, the code must exist as an `ACTIVE` account in the ASYCUDA World Accounting Table (`ACC.TAB`), must be linked to the TIN of the Importer/Exporter (Box 8 / Box 2) or Declarant (Box 14), and must have an available balance $gt.eq$ Total Payable Taxes & Fees.],
  )]
  , kind: table
  )

The ASYCUDA World engine enforces strict cross-field and cross-tab integrity rules between the #strong[SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)], the #strong[Main SAD Tab (`tab-sad`)], and the #strong[Valuation Note Tab (`tab-valuation-note`)]:

#divider()

== 1. Reconciliation with SAD Box 47 (Calculation of Taxes) and Box B (Accounting Details)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Cross-Checked Fields], [Validation Logic],),
    table.hline(),
    [#strong[AN-CF-01]], [#strong[Item-Level Taxes Grid] & #strong[Total Items Duties & Taxes (KHR)] vs. #strong[SAD Box 47 (Calculation of Taxes)]], [Every item tax line in #strong[SAD Box 47] with Method of Payment `MP = 1` (Cash/e-Payment Payable) must appear in the #strong[Item-Level Taxes Grid], and their sum must equal #strong[Total Items Duties & Taxes (KHR)] exactly to the Riel. Duties with `MP = 2` (Exempted/Suspended under QIP, FTA, or Warehouse regimes) are excluded from the payable total.],
    [#strong[AN-CF-02]], [#strong[Declaration Global Taxes Grid] & #strong[Total Global Taxes & Fees (KHR)] vs. #strong[SAD Box 47 Global Fees]], [Declaration-level fees such as the Customs Processing Fee (`CPF`) and Container Scanning Fee (`SCF`) under Prakas No. 452 MEF.GDCE must match the global tax total in #strong[SAD Box 47].],
    [#strong[AN-CF-03]], [#strong[Grand Total Assessed Amount Payable (KHR)] vs. #strong[SAD Box B (Accounting Details)]], [The #strong[Grand Total Assessed Amount Payable (KHR)] (`total-general`) must equal the sum of #strong[Total Items Duties & Taxes (KHR)] (`total-items-taxes`) plus #strong[Total Global Taxes & Fees (KHR)] (`total-global-taxes`), and must match the total amount billed in #strong[SAD Box B].],
  )]
  , kind: table
  )

#divider()

== 2. Chronological and Reference Integrity Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Cross-Checked Fields], [Validation Logic],),
    table.hline(),
    [#strong[AN-CF-04]], [#strong[Registration Date] vs. #strong[Assessment Date] vs. #strong[Receipt Date]], [Strict chronological order is enforced by the server: $ upright("Registration Date") lt.eq upright("Assessment Date") lt.eq upright("Receipt Date") $ A payment receipt (`R-Number`) cannot be generated prior to tax assessment (`A-Number`).],
    [#strong[AN-CF-05]], [#strong[Payment Settlement Status] vs. #strong[Receipt Serial], #strong[Customs Receipt Number], & #strong[Receipt Date]], [\- If #strong[Payment Settlement Status] is `PAID`, then #strong[Receipt Serial] (`R`), #strong[Customs Receipt Number] (`> 0`), and #strong[Receipt Date] MUST be populated, and must match #strong[SAD Box B]. #linebreak()- If #strong[Payment Settlement Status] is `UNPAID`, the receipt fields remain empty/`0` and the system blocks issuance of the Customs Release Order / Exit Note.],
    [#strong[AN-CF-06]], [#strong[Number of Items] vs. #strong[SAD Box 5 (Items)]], [#strong[Number of Items] on the Assessment Notice must equal the total number of declared items in #strong[SAD Box 5] and the total number of item segments in the declaration.],
    [#strong[AN-CF-07]], [#strong[Company Code (TIN)] & #strong[Declarant Code] vs. #strong[SAD Box 8 / Box 2 / Box 14]], [The taxpayer TIN (`Company Code (TIN)`) and broker ID (`Declarant Code`) on the Assessment Notice must match #strong[SAD Box 8] (or #strong[Box 2] for exports) and #strong[SAD Box 14], ensuring that the e-Payment debit or customs tax receipt is credited to the correct legal entity.],
  )]
  , kind: table
  )

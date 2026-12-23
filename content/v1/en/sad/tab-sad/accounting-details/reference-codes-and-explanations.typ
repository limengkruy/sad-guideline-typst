== 1. SAD Accounting Serials & Reference Identifiers (`Box B`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Serial / Code], [Field in Box B], [Official Meaning in ASYCUDA World],),
    table.hline(),
    [`I` / `E` / `T`], [#emph[\(Box A Registration)]], [SAD Registration Serial (`I` = Import, `E` = Export, `T` = Transit) assigned upon initial lodging.],
    [`A`], [#strong[`Assessment Serial` + `Assessment Number`]], [#strong[Official Tax Assessment Reference (`A-Number`)]: Issued when customs assessment is finalized, fixing the legal tax liability in `KHR` under #strong[Article 35 of the Law on Customs].],
    [`R`], [#strong[`Receipt Serial` + `Customs Receipt Number`]], [#strong[Official Customs Payment Receipt (`R-Number`)]: Issued when the assessed duties, taxes, and global fees are paid in full via e-Payment or customs cashier.],
  )]
  , kind: table
  )

#divider()

== 2. Common Modes of Payment (`Mode of Payment`)
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Mode of Payment], [Explanation and Operational Usage],),
    table.hline(),
    [`"E-PAYMENT"`], [#strong[Electronic Tax Payment]: Standard electronic settlement via GDCE partner commercial banks, ACLEDA, ABA, Canadia, Wing, Sathapana, Foreign Trade Bank (`FTB`), or the National Bank of Cambodia (`NBC Bakong`) system.],
    [`"CASH"`], [#strong[Cash / Cashier Settlement]: Direct settlement at an authorized customs treasury/bank counter where e-Payment is not used.],
    [`"BANK GUARANTEE"`], [#strong[Customs Bank Guarantee / Security Deposit]: Used for suspense regimes (`5100`, `5300`, `7100`) and transit (`8000`) where duties and taxes are secured by a registered guarantee (`Guarantee Amount (KHR)`).],
    [`"PREPAYMENT"`], [#strong[Prepayment Account Deduction]: Automated debit from a registered trader prepayment account referenced in #strong[Box 48 (`Deferred Payment`)].],
  )]
  , kind: table
  )

#divider()

== 3. Global Declaration Taxes & Fees (`Global Declaration Taxes & Fees (KHR)`)
Under #strong[Prakas No. 452 MEF.BK] (and related MEF/GDCE schedule of administrative fees), `Global Declaration Taxes & Fees (KHR)` automatically assesses declaration-level service charges in Khmer Riel (`KHR`), such as:

- #strong[Customs Processing Fee (`CPF`)]: Assessed per declaration according to the declaration regime and consignment category (e.g., standard containerized vs. non-containerized/express cargo rates in `KHR`); and
- #strong[Container X-Ray Scanning Fee (`SCF`)]: Assessed when containerized cargo is subject to customs scanning services at port or border checkpoints.

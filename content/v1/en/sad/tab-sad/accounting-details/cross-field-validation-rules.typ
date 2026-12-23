#strong[Box B (Accounting Details)] reconciles financial, tax, and guarantee data across the entire SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 47 --- Calculation of Taxes (`total-tax-amount`, `total-tax-mp`)]], [The sum of `Total Item Taxes Payable (KHR)` across all item lines in Box 47 (where the tax mode of payment is payable cash/e-payment) is aggregated directly into #strong[Box B (`Total Declaration Duties & Taxes Payable (KHR)`)]. For suspense regimes where Box 47 calculates suspended taxes, the suspended total corresponds to `Guarantee Amount (KHR)` in Box B.], [#strong[Automated Accounting Aggregation]: Any change to item values or HS codes in the item segment automatically updates Box 47 and Box B.],
    [#strong[Assessment Notice Tab (`tab-assessment-notice`)]], [Every field in #strong[Box B] (`Assessment Serial`, `Assessment Number`, `Assessment Date`, `Receipt Serial`, `Customs Receipt Number`, `Receipt Date`, `Global Declaration Taxes & Fees (KHR)`, and `Total Declaration Duties & Taxes Payable (KHR)`) is mirrored directly on the official #strong[Assessment Notice] (`ប័ណ្ណកំណត់ពន្ធ`).], [#strong[100% Real-Time Synchronization]: Box B and the Assessment Notice tab read from the same ASYCUDA World accounting ledger.],
    [#strong[Box 28 --- Financial and Banking Data & Box 48 --- Deferred Payment]], [The `Mode of Payment` in Box B must align with the banking/payment details in #strong[Box 28] and any prepayment/credit account in #strong[Box 48].], [#strong[Payment Channel Check]: Ensures e-Payment or prepayment deduction routes to the correct account.],
    [#strong[Box 37 --- Customs Procedure (`extend-procedure-code`, `national-procedure-code`)]], [When Box 37 declares a QIP Master List exemption (`4000-032`), item import duties/taxes in Box 47 are relieved (state burden), so `Total Declaration Duties & Taxes Payable (KHR)` in Box B equals only the `Global Declaration Taxes & Fees (KHR)` (Customs Processing Fee / Scanning Fee). When Box 37 declares a suspense regime (`7100`, `5300`, `8000`), `Guarantee Amount (KHR)` and `Guarantee Date` in Box B are activated.], [#strong[Regime-Driven Accounting]: Box 37 dictates whether taxes appear as payable (`Total Declaration Duties & Taxes Payable (KHR)`) or guaranteed (`Guarantee Amount (KHR)`).],
    [#strong[Box 52 --- Guarantee (Transit)]], [For customs transit declarations (`IM 8` / `TR 8`), the guarantee details in #strong[Box 52] must correspond to `Guarantee Amount (KHR)` and `Guarantee Date` in #strong[Box B].], [#strong[Transit Security Verification]: Prevents transit release without adequate guarantee coverage.],
  )]
  , kind: table
  )

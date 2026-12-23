== General Rule
The #strong[SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)] is #strong[100% system-generated and auto-populated] by the ASYCUDA World taxation and accounting engine once a Single Administrative Document (SAD) passes validation, registration (`C-Number`), and liquidation/assessment (`A-Number`). Declarants and customs brokers do #strong[not] manually type figures directly into the Assessment Notice tab during declaration preparation; instead, all values are derived from the SAD General Segment, Item Segment (Box 47), and the Treasury/e-Payment Receipt module.

#divider()

== Field-by-Field Generation and Population Conditions
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Field Title (EN)], [Condition / Lifecycle Stage], [Data Source in ASYCUDA World],),
    table.hline(),
    [#strong[Customs Office Code]], [#strong[Mandatory (System Auto-Populated)] upon SAD creation/registration.], [Copied from SAD #strong[Box A (Office of Lodgement)] and #strong[Box 29].],
    [#strong[Customs Office Name]], [#strong[Mandatory (System Auto-Populated)] upon SAD creation/registration.], [Looked up automatically from the GDCE Customs Office reference table.],
    [#strong[Model of Declaration]], [#strong[Mandatory (System Auto-Populated)] upon SAD creation.], [Derived from SAD #strong[Box 1 (First Sub-box)] (`IM`, `EX`, etc.).],
    [#strong[General Regime]], [#strong[Mandatory (System Auto-Populated)] upon SAD creation.], [Derived from SAD #strong[Box 1 (Second Sub-box)] (`4`, `1`, `7`, `8`, etc.).],
    [#strong[Registration Year]], [#strong[Mandatory (System-Generated)] at Registration stage.], [Calendar year (`YYYY`) when the SAD receives its `C-Number`.],
    [#strong[Registration Serial]], [#strong[Mandatory (System-Generated)] at Registration stage.], [Fixed serial code `C` for registered customs declarations.],
    [#strong[Registration Number]], [#strong[Mandatory (System-Generated)] at Registration stage.], [Sequential registration number assigned by the customs office.],
    [#strong[Registration Date]], [#strong[Mandatory (System-Generated)] at Registration stage.], [Server date (`DD/MM/YYYY`) of official SAD registration.],
    [#strong[Declarant Reference Year]], [#strong[Mandatory (System Auto-Populated)] from SAD Box 7.], [Year component (`YYYY`) of the declarant's commercial reference.],
    [#strong[Declarant Reference Number]], [#strong[Mandatory (System Auto-Populated)] from SAD Box 7.], [Internal job/tracking number entered by the broker in #strong[Box 7].],
    [#strong[Assessment Year]], [#strong[Mandatory (System-Generated)] at Assessment stage.], [Calendar year (`YYYY`) when the SAD is assessed (`A-Number`).],
    [#strong[Assessment Serial]], [#strong[Mandatory (System-Generated)] at Assessment stage.], [Fixed serial code `A` (or `L`) for liquidated assessments.],
    [#strong[Assessment Number]], [#strong[Mandatory (System-Generated)] at Assessment stage.], [Sequential assessment number assigned upon tax liquidation.],
    [#strong[Post Entry Amendment Number]], [#strong[Mandatory (System-Generated)] at Assessment / Post-Entry stage.], [Defaults to `0` for initial assessment; increments (`1`, `2`, …) if a post-entry re-assessment is performed.],
    [#strong[Assessment Date]], [#strong[Mandatory (System-Generated)] at Assessment stage.], [Server date (`DD/MM/YYYY`) when the `A-Number` is issued.],
    [#strong[Number of Items]], [#strong[Mandatory (System-Calculated)] from SAD Box 5.], [Total count of commodity items declared in the SAD.],
    [#strong[Declarant Code]], [#strong[Mandatory (System Auto-Populated)] from SAD Box 14.], [Registered GDCE broker/declarant identification code.],
    [#strong[Declarant Name]], [#strong[Mandatory (System Auto-Populated)] from SAD Box 14.], [Legal name of the licensed customs broker or declarant.],
    [#strong[Company Code (TIN)]], [#strong[Mandatory (System Auto-Populated)] from SAD Box 8 / Box 2.], [GDT/GDCE Taxpayer Identification Number (TIN) of the importer/exporter.],
    [#strong[Company Name]], [#strong[Mandatory (System Auto-Populated)] from SAD Box 8 / Box 2.], [Registered legal name of the importing or exporting enterprise.],
    [#strong[Mode of Payment]], [#strong[Mandatory (System Auto-Populated)] at Assessment/Payment stage.], [Payment method (`E-PAYMENT`, `CASH`, `BANK GUARANTEE`, `EXEMPT`) linked to Box 48 / Box B.],
    [#strong[Accounting Ledger Code]], [#strong[Conditional (System Auto-Populated)] when account/credit ledger is used.], [Customs accounting ledger or deferred payment account code from Box 48 / Box B.],
    [#strong[Receipt Serial]], [#strong[Conditional (System-Generated)] only after payment settlement.], [Serial letter `R` generated when the customs receipt is issued.],
    [#strong[Customs Receipt Number]], [#strong[Conditional (System-Generated)] only after payment settlement.], [Sequential receipt number (`R-Number`) generated upon bank/cash settlement.],
    [#strong[Receipt Date]], [#strong[Conditional (System-Generated)] only after payment settlement.], [Official date (`DD/MM/YYYY`) of payment settlement and receipt issuance.],
    [#strong[Assessment Statement Serial]], [#strong[Conditional (System-Generated)] upon statement generation.], [Statement serial prefix (typically `S` or `A`) assigned by the accounting module.],
    [#strong[Assessment Statement Number]], [#strong[Conditional (System-Generated)] upon statement generation.], [Official assessment statement tracking number.],
    [#strong[Assessment Statement Date]], [#strong[Conditional (System-Generated)] upon statement generation.], [Official date (`DD/MM/YYYY`) of the assessment statement.],
    [#strong[Item-Level Taxes Grid]], [#strong[Mandatory (System-Calculated)] from SAD Box 47 across all items.], [Populated with item tax lines (`COP`, `SOP`, `VOP`, etc.) for every declared item.],
    [#strong[Declaration Global Taxes Grid]], [#strong[Mandatory (System-Calculated)] at declaration level.], [Populated with global fees (`CPF` Customs Processing Fee, scanning fee, etc.).],
    [#strong[Total Global Taxes & Fees (KHR)]], [#strong[Mandatory (System-Calculated)] at Assessment stage.], [Sum of all rows in the #strong[Declaration Global Taxes Grid] in KHR.],
    [#strong[Total Items Duties & Taxes (KHR)]], [#strong[Mandatory (System-Calculated)] at Assessment stage.], [Sum of all payable duties and taxes across all items in the #strong[Item-Level Taxes Grid] in KHR.],
    [#strong[Grand Total Assessed Amount Payable (KHR)]], [#strong[Mandatory (System-Calculated)] at Assessment stage.], [Sum of `Total Global Taxes & Fees (KHR)` + `Total Items Duties & Taxes (KHR)`.],
    [#strong[Payment Settlement Status]], [#strong[Mandatory (System-Generated)] throughout assessment lifecycle.], [Displays `UNPAID` before payment, `PAID` after receipt issuance, or `GUARANTEED` / `EXEMPTED`.],
    [#strong[Amount for Payment Status in KHR]], [#strong[Mandatory (System-Calculated)] throughout assessment lifecycle.], [Displays the KHR amount corresponding to the current payment status.],
  )]
  , kind: table
  )

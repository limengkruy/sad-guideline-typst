## General Rule
The **SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)** is **100% system-generated and auto-populated** by the ASYCUDA World taxation and accounting engine once a Single Administrative Document (SAD) passes validation, registration (`C-Number`), and liquidation/assessment (`A-Number`). Declarants and customs brokers do **not** manually type figures directly into the Assessment Notice tab during declaration preparation; instead, all values are derived from the SAD General Segment, Item Segment (Box 47), and the Treasury/e-Payment Receipt module.

---

## Field-by-Field Generation and Population Conditions

| Field Title (EN) | Condition / Lifecycle Stage | Data Source in ASYCUDA World |
| :--- | :--- | :--- |
| **Customs Office Code** | **Mandatory (System Auto-Populated)** upon SAD creation/registration. | Copied from SAD **Box A (Office of Lodgement)** and **Box 29**. |
| **Customs Office Name** | **Mandatory (System Auto-Populated)** upon SAD creation/registration. | Looked up automatically from the GDCE Customs Office reference table. |
| **Model of Declaration** | **Mandatory (System Auto-Populated)** upon SAD creation. | Derived from SAD **Box 1 (First Sub-box)** (`IM`, `EX`, etc.). |
| **General Regime** | **Mandatory (System Auto-Populated)** upon SAD creation. | Derived from SAD **Box 1 (Second Sub-box)** (`4`, `1`, `7`, `8`, etc.). |
| **Registration Year** | **Mandatory (System-Generated)** at Registration stage. | Calendar year (`YYYY`) when the SAD receives its `C-Number`. |
| **Registration Serial** | **Mandatory (System-Generated)** at Registration stage. | Fixed serial code `C` for registered customs declarations. |
| **Registration Number** | **Mandatory (System-Generated)** at Registration stage. | Sequential registration number assigned by the customs office. |
| **Registration Date** | **Mandatory (System-Generated)** at Registration stage. | Server date (`DD/MM/YYYY`) of official SAD registration. |
| **Declarant Reference Year** | **Mandatory (System Auto-Populated)** from SAD Box 7. | Year component (`YYYY`) of the declarant's commercial reference. |
| **Declarant Reference Number** | **Mandatory (System Auto-Populated)** from SAD Box 7. | Internal job/tracking number entered by the broker in **Box 7**. |
| **Assessment Year** | **Mandatory (System-Generated)** at Assessment stage. | Calendar year (`YYYY`) when the SAD is assessed (`A-Number`). |
| **Assessment Serial** | **Mandatory (System-Generated)** at Assessment stage. | Fixed serial code `A` (or `L`) for liquidated assessments. |
| **Assessment Number** | **Mandatory (System-Generated)** at Assessment stage. | Sequential assessment number assigned upon tax liquidation. |
| **Post Entry Amendment Number** | **Mandatory (System-Generated)** at Assessment / Post-Entry stage. | Defaults to `0` for initial assessment; increments (`1`, `2`, ...) if a post-entry re-assessment is performed. |
| **Assessment Date** | **Mandatory (System-Generated)** at Assessment stage. | Server date (`DD/MM/YYYY`) when the `A-Number` is issued. |
| **Number of Items** | **Mandatory (System-Calculated)** from SAD Box 5. | Total count of commodity items declared in the SAD. |
| **Declarant Code** | **Mandatory (System Auto-Populated)** from SAD Box 14. | Registered GDCE broker/declarant identification code. |
| **Declarant Name** | **Mandatory (System Auto-Populated)** from SAD Box 14. | Legal name of the licensed customs broker or declarant. |
| **Company Code (TIN)** | **Mandatory (System Auto-Populated)** from SAD Box 8 / Box 2. | GDT/GDCE Taxpayer Identification Number (TIN) of the importer/exporter. |
| **Company Name** | **Mandatory (System Auto-Populated)** from SAD Box 8 / Box 2. | Registered legal name of the importing or exporting enterprise. |
| **Mode of Payment** | **Mandatory (System Auto-Populated)** at Assessment/Payment stage. | Payment method (`E-PAYMENT`, `CASH`, `BANK GUARANTEE`, `EXEMPT`) linked to Box 48 / Box B. |
| **Accounting Ledger Code** | **Conditional (System Auto-Populated)** when account/credit ledger is used. | Customs accounting ledger or deferred payment account code from Box 48 / Box B. |
| **Receipt Serial** | **Conditional (System-Generated)** only after payment settlement. | Serial letter `R` generated when the customs receipt is issued. |
| **Customs Receipt Number** | **Conditional (System-Generated)** only after payment settlement. | Sequential receipt number (`R-Number`) generated upon bank/cash settlement. |
| **Receipt Date** | **Conditional (System-Generated)** only after payment settlement. | Official date (`DD/MM/YYYY`) of payment settlement and receipt issuance. |
| **Assessment Statement Serial** | **Conditional (System-Generated)** upon statement generation. | Statement serial prefix (typically `S` or `A`) assigned by the accounting module. |
| **Assessment Statement Number** | **Conditional (System-Generated)** upon statement generation. | Official assessment statement tracking number. |
| **Assessment Statement Date** | **Conditional (System-Generated)** upon statement generation. | Official date (`DD/MM/YYYY`) of the assessment statement. |
| **Item-Level Taxes Grid** | **Mandatory (System-Calculated)** from SAD Box 47 across all items. | Populated with item tax lines (`COP`, `SOP`, `VOP`, etc.) for every declared item. |
| **Declaration Global Taxes Grid** | **Mandatory (System-Calculated)** at declaration level. | Populated with global fees (`CPF` Customs Processing Fee, scanning fee, etc.). |
| **Total Global Taxes & Fees (KHR)** | **Mandatory (System-Calculated)** at Assessment stage. | Sum of all rows in the **Declaration Global Taxes Grid** in KHR. |
| **Total Items Duties & Taxes (KHR)** | **Mandatory (System-Calculated)** at Assessment stage. | Sum of all payable duties and taxes across all items in the **Item-Level Taxes Grid** in KHR. |
| **Grand Total Assessed Amount Payable (KHR)** | **Mandatory (System-Calculated)** at Assessment stage. | Sum of `Total Global Taxes & Fees (KHR)` + `Total Items Duties & Taxes (KHR)`. |
| **Payment Settlement Status** | **Mandatory (System-Generated)** throughout assessment lifecycle. | Displays `UNPAID` before payment, `PAID` after receipt issuance, or `GUARANTEED` / `EXEMPTED`. |
| **Amount for Payment Status in KHR** | **Mandatory (System-Calculated)** throughout assessment lifecycle. | Displays the KHR amount corresponding to the current payment status. |

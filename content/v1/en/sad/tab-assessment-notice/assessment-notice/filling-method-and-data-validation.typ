Because the #strong[SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)] is generated automatically by ASYCUDA World, declarants and customs officers must verify each field against the underlying SAD boxes and electronic payment records. Below are the data formats, calculation methods, and system validation rules for every placeholder in this section.

#divider()

== 1. Office, Regime & Registration Fields
=== Customs Office Code
- #strong[Data Type:] Text (`5-character alphanumeric UN/LOCODE + office suffix`, e.g., `KHPNH`, `KHKOS`, `KHPNH01`).
- #strong[Validation Rule:] Must match an active GDCE customs office in the reference database and be identical to #strong[SAD Box A].

=== Customs Office Name
- #strong[Data Type:] Text (e.g., `Sihanoukville Autonomous Port Customs Branch`, `Phnom Penh International Airport Customs`).
- #strong[Validation Rule:] System-populated read-only string corresponding to #strong[Customs Office Code].

=== Model of Declaration
- #strong[Data Type:] Text (`2–3 uppercase letters`, e.g., `IM`, `EX`).
- #strong[Validation Rule:] Must match #strong[SAD Box 1 (Sub-box 1)].

=== General Regime
- #strong[Data Type:] Text (`1 numeric digit`, e.g., `4` for Home Use, `1` for Outright Export, `7` for Customs Warehousing, `5` for Temporary Import/QIP).
- #strong[Validation Rule:] Must match #strong[SAD Box 1 (Sub-box 2)].

=== Registration Year
- #strong[Data Type:] Number (`4-digit year YYYY`, e.g., `2026`).
- #strong[Validation Rule:] Must match the calendar year of registration.

=== Registration Serial
- #strong[Data Type:] Text (`1 uppercase letter`, standard value `C`).
- #strong[Validation Rule:] Assigned automatically by ASYCUDA World upon registration.

=== Registration Number
- #strong[Data Type:] Number (Positive integer, e.g., `45812`).
- #strong[Validation Rule:] Unique sequential number within the #strong[Customs Office Code] and #strong[Registration Year].

=== Registration Date
- #strong[Data Type:] Text (`DD/MM/YYYY`, e.g., `15/10/2026`).
- #strong[Validation Rule:] Valid calendar date assigned by the ASYCUDA World server clock.

=== Declarant Reference Year
- #strong[Data Type:] Number (`4-digit year YYYY`, e.g., `2026`).
- #strong[Validation Rule:] Extracted from #strong[SAD Box 7].

=== Declarant Reference Number
- #strong[Data Type:] Text (Alphanumeric string up to 35 characters, e.g., `IMP-2026-00842`).
- #strong[Validation Rule:] Extracted from #strong[SAD Box 7]\; must be unique per declarant code within the reference year.

#divider()

== 2. Assessment, Post-Entry & Trader Identification Fields
=== Assessment Year
- #strong[Data Type:] Number (`4-digit year YYYY`, e.g., `2026`).
- #strong[Validation Rule:] Calendar year when the declaration is assessed (`AssessmentYear >= RegistrationYear`).

=== Assessment Serial
- #strong[Data Type:] Text (`1 uppercase letter`, standard value `A`).
- #strong[Validation Rule:] System-assigned serial prefix for assessed declarations.

=== Assessment Number
- #strong[Data Type:] Number (Positive integer, e.g., `45790`).
- #strong[Validation Rule:] Sequential number assigned per customs office upon tax liquidation.

=== Post Entry Amendment Number
- #strong[Data Type:] Number (Non-negative integer, `0` for original assessment; `1`, `2`, … for post-entry amendments).
- #strong[Validation Rule:] Automatically incremented by ASYCUDA World whenever a Post-Entry reregistration/re-assessment is approved.

=== Assessment Date
- #strong[Data Type:] Text (`DD/MM/YYYY`, e.g., `15/10/2026`).
- #strong[Validation Rule:] Must be greater than or equal to #strong[Registration Date].

=== Number of Items
- #strong[Data Type:] Number (Positive integer `>= 1`, e.g., `2`).
- #strong[Validation Rule:] Must equal the count of item segments in the SAD and match #strong[SAD Box 5].

=== Declarant Code
- #strong[Data Type:] Text (GDCE Broker/Declarant ID, e.g., `CB-0142` or TIN).
- #strong[Validation Rule:] Must match #strong[SAD Box 14].

=== Declarant Name
- #strong[Data Type:] Text (Registered legal name of the customs broker/declarant).
- #strong[Validation Rule:] Auto-populated from the GDCE Broker Registry based on #strong[Declarant Code].

=== Company Code (TIN)
- #strong[Data Type:] Text (Taxpayer Identification Number, e.g., `K001-901234567`).
- #strong[Validation Rule:] Must match the importer TIN in #strong[SAD Box 8] (for imports) or exporter TIN in #strong[SAD Box 2] (for exports).

=== Company Name
- #strong[Data Type:] Text (Registered corporate name of the importer/exporter).
- #strong[Validation Rule:] Auto-populated from the GDT/GDCE taxpayer registry corresponding to #strong[Company Code (TIN)].

#divider()

== 3. Payment, Receipt & Statement Fields
=== Mode of Payment
- #strong[Data Type:] Text (e.g., `E-PAYMENT`, `CASH`, `BANK GUARANTEE`, `SUSPENDED / EXEMPT`).
- #strong[Validation Rule:] Indicates the settlement channel recorded in #strong[SAD Box 48 / Box B] or the cashier module.

=== Accounting Ledger Code
- #strong[Data Type:] Text (Alphanumeric account/ledger code, e.g., `ACC-EPAY-01`, `BG-2026-0091`).
- #strong[Validation Rule:] Populated from #strong[SAD Box 48] or the customs treasury ledger table.

=== Receipt Serial
- #strong[Data Type:] Text (`1 uppercase letter`, standard value `R`, or empty `""` if unpaid).
- #strong[Validation Rule:] Populated only when payment is settled.

=== Customs Receipt Number
- #strong[Data Type:] Number (Positive integer, e.g., `88310`, or `0` if unpaid).
- #strong[Validation Rule:] Matches the official `R-Number` in #strong[SAD Box B (Accounting Details)].

=== Receipt Date
- #strong[Data Type:] Text (`DD/MM/YYYY`, e.g., `15/10/2026`, or `""` if unpaid).
- #strong[Validation Rule:] Must be greater than or equal to #strong[Assessment Date].

=== Assessment Statement Serial
- #strong[Data Type:] Text (`1 uppercase letter`, e.g., `S` or `A`).
- #strong[Validation Rule:] System-assigned serial letter for the assessment statement.

=== Assessment Statement Number
- #strong[Data Type:] Number (Positive integer, e.g., `45790`).
- #strong[Validation Rule:] Sequential statement number generated upon assessment.

=== Assessment Statement Date
- #strong[Data Type:] Text (`DD/MM/YYYY`, e.g., `15/10/2026`).
- #strong[Validation Rule:] Matches the date the assessment notice statement was issued.

#divider()

== 4. Tax Grids, Summary Totals & Payment Status
=== Item-Level Taxes Grid
- #strong[Data Type:] List of objects (`type: "list"`). Each entry represents an assessed commodity tax line or item summary containing:
  - `item-number`: Item sequence number (`1`, `2`, …)
  - `hs-code`: 8-digit AHTN tariff code from Box 33
  - `tax-code`: Duty/tax code (`COP`, `SOP`, `VOP`, `AT`, `EXD`)
  - `tax-base-khr`: Taxable value in KHR
  - `tax-rate`: Applicable percentage or specific rate
  - `payment-mode`: Method of payment (`1` = Cash/Payable, `2` = Suspended/Exempted)
  - `tax-amount-khr`: Liquidated payable tax amount in KHR

=== Declaration Global Taxes Grid
- #strong[Data Type:] List of objects (`type: "list"`). Each entry represents a declaration-level fee containing:
  - `tax-code`: Global fee code (e.g., `CPF` for Customs Processing Fee, `SCF` for Container Scanning Fee)
  - `tax-description`: Fee description
  - `payment-mode`: `1` (Payable)
  - `tax-amount-khr`: Fee amount in KHR

=== Total Global Taxes & Fees (KHR)
- #strong[Data Type:] Number (Integer in KHR, e.g., `60000`).
- #strong[Validation Rule:]
  $ upright("Total Global Taxes &Fees (KHR)") = sum upright("Payable Amounts in Declaration Global Taxes Grid") $

=== Total Items Duties & Taxes (KHR)
- #strong[Data Type:] Number (Integer in KHR, e.g., `32794200`).
- #strong[Validation Rule:]
  $ upright("Total Items Duties &Taxes (KHR)") = sum upright("Payable Amounts (MP = 1) in Item-Level Taxes Grid") $

=== Grand Total Assessed Amount Payable (KHR)
- #strong[Data Type:] Number (Integer in KHR, e.g., `32854200`).
- #strong[Validation Rule:]
  $ upright("Grand Total Assessed Amount Payable (KHR)") = upright("Total Items Duties &Taxes (KHR)") + upright("Total Global Taxes &Fees (KHR)") $

=== Payment Settlement Status
- #strong[Data Type:] Text (`PAID`, `UNPAID`, `GUARANTEED`, `PARTIALLY PAID`).
- #strong[Validation Rule:] Automatically transitions from `UNPAID` to `PAID` once the e-Payment or cashier receipt (`R-Number`) is confirmed for the full assessed amount.

=== Amount for Payment Status in KHR
- #strong[Data Type:] Number (Integer in KHR, e.g., `32854200`).
- #strong[Validation Rule:] Reflects the settled KHR amount (when `PAID`) or the outstanding KHR balance due (when `UNPAID`).

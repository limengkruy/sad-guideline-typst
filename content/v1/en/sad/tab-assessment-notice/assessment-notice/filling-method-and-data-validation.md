Because the **SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)** is generated automatically by ASYCUDA World, declarants and customs officers must verify each field against the underlying SAD boxes and electronic payment records. Below are the data formats, calculation methods, and system validation rules for every placeholder in this section.

---

## 1. Office, Regime & Registration Fields

### Customs Office Code
- **Data Type:** Text (`5-character alphanumeric UN/LOCODE + office suffix`, e.g., `KHPNH`, `KHKOS`, `KHPNH01`).
- **Validation Rule:** Must match an active GDCE customs office in the reference database and be identical to **SAD Box A**.

### Customs Office Name
- **Data Type:** Text (e.g., `Sihanoukville Autonomous Port Customs Branch`, `Phnom Penh International Airport Customs`).
- **Validation Rule:** System-populated read-only string corresponding to **Customs Office Code**.

### Model of Declaration
- **Data Type:** Text (`2–3 uppercase letters`, e.g., `IM`, `EX`).
- **Validation Rule:** Must match **SAD Box 1 (Sub-box 1)**.

### General Regime
- **Data Type:** Text (`1 numeric digit`, e.g., `4` for Home Use, `1` for Outright Export, `7` for Customs Warehousing, `5` for Temporary Import/QIP).
- **Validation Rule:** Must match **SAD Box 1 (Sub-box 2)**.

### Registration Year
- **Data Type:** Number (`4-digit year YYYY`, e.g., `2026`).
- **Validation Rule:** Must match the calendar year of registration.

### Registration Serial
- **Data Type:** Text (`1 uppercase letter`, standard value `C`).
- **Validation Rule:** Assigned automatically by ASYCUDA World upon registration.

### Registration Number
- **Data Type:** Number (Positive integer, e.g., `45812`).
- **Validation Rule:** Unique sequential number within the **Customs Office Code** and **Registration Year**.

### Registration Date
- **Data Type:** Text (`DD/MM/YYYY`, e.g., `15/10/2026`).
- **Validation Rule:** Valid calendar date assigned by the ASYCUDA World server clock.

### Declarant Reference Year
- **Data Type:** Number (`4-digit year YYYY`, e.g., `2026`).
- **Validation Rule:** Extracted from **SAD Box 7**.

### Declarant Reference Number
- **Data Type:** Text (Alphanumeric string up to 35 characters, e.g., `IMP-2026-00842`).
- **Validation Rule:** Extracted from **SAD Box 7**; must be unique per declarant code within the reference year.

---

## 2. Assessment, Post-Entry & Trader Identification Fields

### Assessment Year
- **Data Type:** Number (`4-digit year YYYY`, e.g., `2026`).
- **Validation Rule:** Calendar year when the declaration is assessed (`AssessmentYear >= RegistrationYear`).

### Assessment Serial
- **Data Type:** Text (`1 uppercase letter`, standard value `A`).
- **Validation Rule:** System-assigned serial prefix for assessed declarations.

### Assessment Number
- **Data Type:** Number (Positive integer, e.g., `45790`).
- **Validation Rule:** Sequential number assigned per customs office upon tax liquidation.

### Post Entry Amendment Number
- **Data Type:** Number (Non-negative integer, `0` for original assessment; `1`, `2`, ... for post-entry amendments).
- **Validation Rule:** Automatically incremented by ASYCUDA World whenever a Post-Entry reregistration/re-assessment is approved.

### Assessment Date
- **Data Type:** Text (`DD/MM/YYYY`, e.g., `15/10/2026`).
- **Validation Rule:** Must be greater than or equal to **Registration Date**.

### Number of Items
- **Data Type:** Number (Positive integer `>= 1`, e.g., `2`).
- **Validation Rule:** Must equal the count of item segments in the SAD and match **SAD Box 5**.

### Declarant Code
- **Data Type:** Text (GDCE Broker/Declarant ID, e.g., `CB-0142` or TIN).
- **Validation Rule:** Must match **SAD Box 14**.

### Declarant Name
- **Data Type:** Text (Registered legal name of the customs broker/declarant).
- **Validation Rule:** Auto-populated from the GDCE Broker Registry based on **Declarant Code**.

### Company Code (TIN)
- **Data Type:** Text (Taxpayer Identification Number, e.g., `K001-901234567`).
- **Validation Rule:** Must match the importer TIN in **SAD Box 8** (for imports) or exporter TIN in **SAD Box 2** (for exports).

### Company Name
- **Data Type:** Text (Registered corporate name of the importer/exporter).
- **Validation Rule:** Auto-populated from the GDT/GDCE taxpayer registry corresponding to **Company Code (TIN)**.

---

## 3. Payment, Receipt & Statement Fields

### Mode of Payment
- **Data Type:** Text (e.g., `E-PAYMENT`, `CASH`, `BANK GUARANTEE`, `SUSPENDED / EXEMPT`).
- **Validation Rule:** Indicates the settlement channel recorded in **SAD Box 48 / Box B** or the cashier module.

### Accounting Ledger Code
- **Data Type:** Text (Alphanumeric account/ledger code, e.g., `ACC-EPAY-01`, `BG-2026-0091`).
- **Validation Rule:** Populated from **SAD Box 48** or the customs treasury ledger table.

### Receipt Serial
- **Data Type:** Text (`1 uppercase letter`, standard value `R`, or empty `""` if unpaid).
- **Validation Rule:** Populated only when payment is settled.

### Customs Receipt Number
- **Data Type:** Number (Positive integer, e.g., `88310`, or `0` if unpaid).
- **Validation Rule:** Matches the official `R-Number` in **SAD Box B (Accounting Details)**.

### Receipt Date
- **Data Type:** Text (`DD/MM/YYYY`, e.g., `15/10/2026`, or `""` if unpaid).
- **Validation Rule:** Must be greater than or equal to **Assessment Date**.

### Assessment Statement Serial
- **Data Type:** Text (`1 uppercase letter`, e.g., `S` or `A`).
- **Validation Rule:** System-assigned serial letter for the assessment statement.

### Assessment Statement Number
- **Data Type:** Number (Positive integer, e.g., `45790`).
- **Validation Rule:** Sequential statement number generated upon assessment.

### Assessment Statement Date
- **Data Type:** Text (`DD/MM/YYYY`, e.g., `15/10/2026`).
- **Validation Rule:** Matches the date the assessment notice statement was issued.

---

## 4. Tax Grids, Summary Totals & Payment Status

### Item-Level Taxes Grid
- **Data Type:** List of objects (`type: "list"`). Each entry represents an assessed commodity tax line or item summary containing:
  - `item-number`: Item sequence number (`1`, `2`, ...)
  - `hs-code`: 8-digit AHTN tariff code from Box 33
  - `tax-code`: Duty/tax code (`COP`, `SOP`, `VOP`, `AT`, `EXD`)
  - `tax-base-khr`: Taxable value in KHR
  - `tax-rate`: Applicable percentage or specific rate
  - `payment-mode`: Method of payment (`1` = Cash/Payable, `2` = Suspended/Exempted)
  - `tax-amount-khr`: Liquidated payable tax amount in KHR

### Declaration Global Taxes Grid
- **Data Type:** List of objects (`type: "list"`). Each entry represents a declaration-level fee containing:
  - `tax-code`: Global fee code (e.g., `CPF` for Customs Processing Fee, `SCF` for Container Scanning Fee)
  - `tax-description`: Fee description
  - `payment-mode`: `1` (Payable)
  - `tax-amount-khr`: Fee amount in KHR

### Total Global Taxes & Fees (KHR)
- **Data Type:** Number (Integer in KHR, e.g., `60000`).
- **Validation Rule:**
  $$\text{Total Global Taxes \& Fees (KHR)} = \sum \text{Payable Amounts in Declaration Global Taxes Grid}$$

### Total Items Duties & Taxes (KHR)
- **Data Type:** Number (Integer in KHR, e.g., `32794200`).
- **Validation Rule:**
  $$\text{Total Items Duties \& Taxes (KHR)} = \sum \text{Payable Amounts (MP = 1) in Item-Level Taxes Grid}$$

### Grand Total Assessed Amount Payable (KHR)
- **Data Type:** Number (Integer in KHR, e.g., `32854200`).
- **Validation Rule:**
  $$\text{Grand Total Assessed Amount Payable (KHR)} = \text{Total Items Duties \& Taxes (KHR)} + \text{Total Global Taxes \& Fees (KHR)}$$

### Payment Settlement Status
- **Data Type:** Text (`PAID`, `UNPAID`, `GUARANTEED`, `PARTIALLY PAID`).
- **Validation Rule:** Automatically transitions from `UNPAID` to `PAID` once the e-Payment or cashier receipt (`R-Number`) is confirmed for the full assessed amount.

### Amount for Payment Status in KHR
- **Data Type:** Number (Integer in KHR, e.g., `32854200`).
- **Validation Rule:** Reflects the settled KHR amount (when `PAID`) or the outstanding KHR balance due (when `UNPAID`).

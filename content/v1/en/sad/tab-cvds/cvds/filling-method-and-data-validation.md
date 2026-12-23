This guide details the data entry method, formatting rules, and ASYCUDA World validation checks for each field in the **SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)** section.

---

## 1. Office, Regime & Ruling Identification Fields

### Customs Office Code
- **How to Fill:** Auto-populated from **SAD Box A** or selected from the dropdown list (e.g., `KHKOS`, `KHPNH`, `KHPNH01`).
- **Validation Rule:** Must be a valid 5-to-7 character GDCE customs office code.

### Customs Office Name
- **How to Fill:** System-populated read-only text corresponding to **Customs Office Code**.
- **Validation Rule:** Automatically verified against the GDCE office directory.

### Declaration Model Code
- **How to Fill:** Auto-populated from **SAD Box 1** (e.g., `IM` for Import declarations, `EX` for Export declarations).
- **Validation Rule:** Must match the regime model in **SAD Box 1**.

### CVDS Valuation Approval Ruling Number
- **How to Fill:** Enter the exact alphanumeric reference number of the GDCE CVDS Valuation Approval Certificate, Advance Ruling on Customs Valuation, or Valuation Verification Sheet (e.g., `CVDS-2026-004182`, `AR-VAL-2026-0105`).
- **Validation Rule:** Validated against the active GDCE CVDS database to confirm that the approval number exists, has not expired, and belongs to the declared **Importer Code (TIN)**.

### Valuation Ruling Approval Date
- **How to Fill:** Enter or select the official approval date in `DD/MM/YYYY` format (e.g., `12/10/2026`).
- **Validation Rule:** Must be a valid calendar date on or before the **Linked Declaration Registration Date** (for pre-arrival rulings) or on/after registration (for clearance-stage valuation decisions).

### Linked Customs Declaration Number
- **How to Fill:** Auto-populated with the sequential `C-Number` (`Registration Number`) of the SAD (e.g., `45812`).
- **Validation Rule:** Positive integer matching the registered SAD number.

### Linked Declaration Registration Date
- **How to Fill:** Auto-populated with the SAD registration date in `DD/MM/YYYY` format (e.g., `15/10/2026`).
- **Validation Rule:** Must match the SAD **Registration Date**.

### Customs Clearance Office Code
- **How to Fill:** Select the customs office code where the cargo is physically cleared and assessed (e.g., `KHKOS`, `KHPNH`, `KHPAP`).
- **Validation Rule:** Must be a valid operational GDCE customs clearance office code.

### Customs Clearance Office Name
- **How to Fill:** System-populated read-only name corresponding to **Customs Clearance Office Code**.
- **Validation Rule:** Automatically matched from the reference table.

---

## 2. Trader Identification & Supporting Documents Grid

### Importer Code (TIN)
- **How to Fill:** Auto-populated from **SAD Box 8** or selected from the taxpayer registry (e.g., `K001-901234567`).
- **Validation Rule:** Must match an active GDT/GDCE Taxpayer Identification Number and match the importer TIN on the linked CVDS ruling.

### Importer Name
- **How to Fill:** Auto-populated legal company name corresponding to **Importer Code (TIN)** (e.g., `CAMBODIA GLOBAL TRADING CO., LTD.`).
- **Validation Rule:** Read-only lookup from the taxpayer database.

### Exporter Code (TIN)
- **How to Fill:** Enter the foreign supplier/exporter reference code registered in CVDS (e.g., `EXP-CN-884120` or `FOREIGN-SUPPLIER`), or the Cambodian exporter TIN for export declarations.
- **Validation Rule:** Text string up to 35 characters.

### Exporter Name
- **How to Fill:** Auto-populated from **SAD Box 2** or entered manually in uppercase matching the Commercial Invoice (e.g., `FOSHAN CERAMICS EXPORT CO., LTD.`).
- **Validation Rule:** Non-empty text string matching the foreign seller on the invoice and sales contract.

### CVDS Supporting Documents Grid
- **How to Fill:** Add one row per valuation supporting document into the **CVDS Supporting Documents Grid** (`supporting-document-list`). Each row object includes:
  - `document-code`: Document type code (e.g., `CVDS-APP`, `INV-380`, `CONTRACT`, `TT-SLIP`, `PRICELIST`, `ADV-RUL`)
  - `document-name`: Descriptive title of the valuation document
  - `document-reference`: Official document or certificate reference number
  - `issue-date`: Date of issuance (`DD/MM/YYYY`)
  - `valuation-method`: Applicable WTO/GDCE Valuation Method (`Method 1`, `Method 2`, `Method 3`, `Method 6`)
  - `approved-unit-price-usd`: Approved or verified unit/total price in USD (or invoice currency)
- **Validation Rule:** Must be a valid list (`type: "list"`) containing at least one supporting record when CVDS verification is active.

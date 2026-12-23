This guide details the data entry method, formatting rules, and ASYCUDA World validation checks for each field in the #strong[SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)] section.

#divider()

== 1. Office, Regime & Ruling Identification Fields
=== Customs Office Code
- #strong[How to Fill:] Auto-populated from #strong[SAD Box A] or selected from the dropdown list (e.g., `KHKOS`, `KHPNH`, `KHPNH01`).
- #strong[Validation Rule:] Must be a valid 5-to-7 character GDCE customs office code.

=== Customs Office Name
- #strong[How to Fill:] System-populated read-only text corresponding to #strong[Customs Office Code].
- #strong[Validation Rule:] Automatically verified against the GDCE office directory.

=== Declaration Model Code
- #strong[How to Fill:] Auto-populated from #strong[SAD Box 1] (e.g., `IM` for Import declarations, `EX` for Export declarations).
- #strong[Validation Rule:] Must match the regime model in #strong[SAD Box 1].

=== CVDS Valuation Approval Ruling Number
- #strong[How to Fill:] Enter the exact alphanumeric reference number of the GDCE CVDS Valuation Approval Certificate, Advance Ruling on Customs Valuation, or Valuation Verification Sheet (e.g., `CVDS-2026-004182`, `AR-VAL-2026-0105`).
- #strong[Validation Rule:] Validated against the active GDCE CVDS database to confirm that the approval number exists, has not expired, and belongs to the declared #strong[Importer Code (TIN)].

=== Valuation Ruling Approval Date
- #strong[How to Fill:] Enter or select the official approval date in `DD/MM/YYYY` format (e.g., `12/10/2026`).
- #strong[Validation Rule:] Must be a valid calendar date on or before the #strong[Linked Declaration Registration Date] (for pre-arrival rulings) or on/after registration (for clearance-stage valuation decisions).

=== Linked Customs Declaration Number
- #strong[How to Fill:] Auto-populated with the sequential `C-Number` (`Registration Number`) of the SAD (e.g., `45812`).
- #strong[Validation Rule:] Positive integer matching the registered SAD number.

=== Linked Declaration Registration Date
- #strong[How to Fill:] Auto-populated with the SAD registration date in `DD/MM/YYYY` format (e.g., `15/10/2026`).
- #strong[Validation Rule:] Must match the SAD #strong[Registration Date].

=== Customs Clearance Office Code
- #strong[How to Fill:] Select the customs office code where the cargo is physically cleared and assessed (e.g., `KHKOS`, `KHPNH`, `KHPAP`).
- #strong[Validation Rule:] Must be a valid operational GDCE customs clearance office code.

=== Customs Clearance Office Name
- #strong[How to Fill:] System-populated read-only name corresponding to #strong[Customs Clearance Office Code].
- #strong[Validation Rule:] Automatically matched from the reference table.

#divider()

== 2. Trader Identification & Supporting Documents Grid
=== Importer Code (TIN)
- #strong[How to Fill:] Auto-populated from #strong[SAD Box 8] or selected from the taxpayer registry (e.g., `K001-901234567`).
- #strong[Validation Rule:] Must match an active GDT/GDCE Taxpayer Identification Number and match the importer TIN on the linked CVDS ruling.

=== Importer Name
- #strong[How to Fill:] Auto-populated legal company name corresponding to #strong[Importer Code (TIN)] (e.g., `CAMBODIA GLOBAL TRADING CO., LTD.`).
- #strong[Validation Rule:] Read-only lookup from the taxpayer database.

=== Exporter Code (TIN)
- #strong[How to Fill:] Enter the foreign supplier/exporter reference code registered in CVDS (e.g., `EXP-CN-884120` or `FOREIGN-SUPPLIER`), or the Cambodian exporter TIN for export declarations.
- #strong[Validation Rule:] Text string up to 35 characters.

=== Exporter Name
- #strong[How to Fill:] Auto-populated from #strong[SAD Box 2] or entered manually in uppercase matching the Commercial Invoice (e.g., `FOSHAN CERAMICS EXPORT CO., LTD.`).
- #strong[Validation Rule:] Non-empty text string matching the foreign seller on the invoice and sales contract.

=== CVDS Supporting Documents Grid
- #strong[How to Fill:] Add one row per valuation supporting document into the #strong[CVDS Supporting Documents Grid] (`supporting-document-list`). Each row object includes:
  - `document-code`: Document type code (e.g., `CVDS-APP`, `INV-380`, `CONTRACT`, `TT-SLIP`, `PRICELIST`, `ADV-RUL`)
  - `document-name`: Descriptive title of the valuation document
  - `document-reference`: Official document or certificate reference number
  - `issue-date`: Date of issuance (`DD/MM/YYYY`)
  - `valuation-method`: Applicable WTO/GDCE Valuation Method (`Method 1`, `Method 2`, `Method 3`, `Method 6`)
  - `approved-unit-price-usd`: Approved or verified unit/total price in USD (or invoice currency)
- #strong[Validation Rule:] Must be a valid list (`type: "list"`) containing at least one supporting record when CVDS verification is active.

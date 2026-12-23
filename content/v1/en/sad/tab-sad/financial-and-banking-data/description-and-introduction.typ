Box 28 (#strong[28 - Financial and Banking Data]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system captures the commercial banking details, international payment settlement mechanism, and banking transaction reference numbers associated with the imported or exported consignment.

=== Sub-fields Overview
+ #strong[Bank Code] (`text`):
  - The identification code of the licensed commercial bank in Cambodia facilitating the international trade settlement or issuing the financial guarantee.
+ #strong[Terms of Payment Code] (`number`):
  - A numeric code identifying the method of international commercial payment agreed between the buyer and seller (e.g., `1` for Documentary Letter of Credit (`L/C`), `2` for Telegraphic Transfer (`T/T`), `3` for Cash / Advance Payment).
+ #strong[Payment Terms Description] (`text`):
  - The descriptive title of the selected payment method (auto-populated from the #strong[Terms of Payment Code] or entered manually when required).
+ #strong[Bank Name] (`text`):
  - The full registered name of the commercial bank corresponding to the selected #strong[Bank Code] (auto-populated by ASYCUDA World).
+ #strong[Bank Branch Code] (`text`):
  - The code identifying the specific branch of the commercial bank handling the trade finance dossier or remittance.
+ #strong[Bank File / L/C Reference] (`text`):
  - The specific Documentary Letter of Credit (`L/C`) number, outward/inward telegraphic transfer (`T/T`) reference number, or bank guarantee dossier reference.

=== Purpose and Operational Role
- #strong[Customs Valuation & Audit Trail:] Provides the General Department of Customs and Excise (GDCE) Post-Clearance Audit (PCA) and Valuation units with verifiable financial links between the commercial invoice (Box 22), the nature of transaction (Box 24), and actual bank remittances.
- #strong[Anti-Money Laundering (AML) & Trade-Based Money Laundering (TBML) Monitoring:] Supports cross-verification of trade finance flows with the National Bank of Cambodia (NBC) and licensed commercial banks.

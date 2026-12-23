## Key Practical Considerations for Declarants and Customs Officers

1. **Dual Function as "Customs Value" and "Statistical Value":**
   - In the UNCTAD ASYCUDA World data model, the internal database field for Box 46 is named `Statistical Value` (`statistical-value`), while on the Cambodian SAD interface and in customs law it serves simultaneously as:
     - The **Dutiable Customs Value (`CIF` in `KHR`)** used as the tax base for assessing import duties and taxes in Box 47; and
     - The **National Trade Statistical Value (`CIF` for imports / `FOB` for exports in `KHR`)** used for macroeconomic trade reporting.

2. **Cascade Impact on Box 47 (`Calculation of Taxes`):**
   - Any change of even `1 USD` in Box 42 or the Valuation Note alters **Dutiable Customs Value (KHR)** in Box 46, which in turn cascades through **all** ad valorem tax layers in Box 47:
     1. **Customs Duty (`COP`):** $\text{Box 46} \times \text{CD Rate}$
     2. **Special Tax (`SOP`):** $(\text{Box 46} + \text{COP}) \times \text{ST Rate}$
     3. **Value Added Tax (`VOP`):** $(\text{Box 46} + \text{COP} + \text{SOP}) \times 10\%$
   - Declarants should always verify Box 46 before proceeding to tax assessment (`Box 47`) and payment.

3. **Treatment of Inland Freight Inside Cambodia on `DDP` / `DAP` Imports:**
   - Under **Prakas No. 387 MEF.CD**, post-importation inland transport costs incurred **after** the goods have entered the first point of entry into the Cambodian customs territory (for example, domestic trucking from Sihanoukville Port to a factory in Phnom Penh under `DAP` or `DDP` terms) may be deducted from the customs value **only if** they are clearly itemized and shown separately from international freight on the commercial invoice and transport contract, and properly entered in the internal freight deduction fields of the **Valuation Note** (`tab-valuation-note`).

4. **Record Retention for Post-Clearance Audit (PCA):**
   - Under **Article 57 of the Law on Customs (2007)**, importers and customs brokers must retain all commercial invoices, bank remittance slips (`T/T`, `L/C`), freight invoices, and marine insurance policies supporting the calculation of **Dutiable Customs Value (KHR)** in Box 46 for **at least 3 years** (and up to 10 years in cases of suspected fraud) for inspection by the GDCE Department of Post-Clearance Audit.

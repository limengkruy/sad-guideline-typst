## Overview and Purpose

**Box 46 (Customs / Statistical Value (KHR))** is an item-level valuation segment on the Single Administrative Document (SAD) in the **ASYCUDA World** system of the General Department of Customs and Excise of Cambodia (GDCE). It displays the system-calculated **Dutiable Customs Value (KHR)** (also serving as the national trade statistical value) for the specific commodity item line, expressed in **Khmer Riel (`KHR`)**.

Under **Article 21 and Article 22 of the Law on Customs (2007)** and **Prakas No. 387 MEF.CD (2008)**, the customs value of imported goods in Cambodia is determined on a **CIF (Cost, Insurance, and Freight)** basis up to the first point of entry into the Cambodian customs territory, whereas the customs and statistical value of exported goods is determined on an **FOB (Free On Board)** basis at the point of exit from Cambodia. Because all customs duties, excise/special taxes, and import VAT in Cambodia are assessed and paid in the national currency (`KHR`), Box 46 serves as the primary monetary base (`Tax Base` for Customs Duty `COP` in Box 47) and the official foundation for national merchandise trade statistics compiled by GDCE and the National Institute of Statistics.

## Structure of Box 46

Box 46 is located on the Goods Item segment of the SAD (immediately following Box 45 Valuation Adjustment and directly above Box 47 Calculation of Taxes) and contains a single numeric field:

### Dutiable Customs Value (KHR)

The **Dutiable Customs Value (KHR)** represents the complete customs value of the item line in Khmer Riel after ASYCUDA World converts the foreign-currency commercial price in Box 42 (`Item Commercial Price (Foreign Currency)`) using the official exchange rate in Box 23 (`Exchange Rate`), and adds or deducts any apportioned external freight, insurance, other charges, or deductions configured in the **Valuation Note** (`tab-valuation-note`) and **Box 45 (`Valuation Adjustment Factor`)**.

## Operational Role in ASYCUDA World

1. **Primary Tax Base for Box 47 (`Calculation of Taxes`):** For ad valorem tariff lines, the value in Box 46 (`Dutiable Customs Value (KHR)`) is transferred directly into the `Tax Base` column of the first tax line (`COP` - Customs Duty) in Box 47, which then cascades into Special Tax (`SOP`) and Value Added Tax (`VOP`).
2. **Header Reconciliation (`Box 12 - Total Adjustment / Value Details`):** The sum of **Dutiable Customs Value (KHR)** across all item lines on the SAD is reconciled with the total customs value on the **Valuation Note General Segment** (`tab-valuation-note`).
3. **National Trade Statistics Compilation:** Even when goods are exempt from duties and taxes (for example, QIP raw material imports under `CPC 4000 032`, diplomatic imports, or duty-free exports under `CPC 1000 000`), Box 46 is mandatory because GDCE uses this figure to publish Cambodia's official monthly and annual import/export trade statistics.

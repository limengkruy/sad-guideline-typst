## Mandatory Auto-Calculation Across All Regimes

In **ASYCUDA World**, **Box 46 (Customs / Statistical Value (KHR))** is **mandatory for every item line on every SAD**, regardless of whether the declaration is an import, export, transit, or suspense regime, and regardless of whether duties and taxes are payable or exempted.

### Dutiable Customs Value (KHR)

| Declaration Regime | Filling Status | Valuation Basis and System Behavior |
| :--- | :--- | :--- |
| **All Import Regimes (`IM 4`, `IM 5`, `IM 6`, `IM 7`, `IM 9`)** | **Mandatory (System-Calculated)** | Automatically calculated by ASYCUDA World on a **CIF (Cost, Insurance, and Freight)** basis in Khmer Riel (`KHR`) at the Cambodian border/port of entry, based on Box 42 (`Item Commercial Price`), Box 23 (`Exchange Rate`), Box 20 (`Delivery Terms`), Box 45 (`Valuation Adjustment Factor`), and the **Valuation Note** (`tab-valuation-note`). |
| **All Export Regimes (`EX 1`, `EX 2`, `EX 3`)** | **Mandatory (System-Calculated)** | Automatically calculated by ASYCUDA World on an **FOB (Free On Board / Free Carrier at Frontier)** basis in Khmer Riel (`KHR`) at the Cambodian point of exit. |
| **Customs Transit (`TR 8`)** | **Mandatory (System-Calculated)** | Automatically calculated in `KHR` from the declared invoice value and exchange rate to establish the customs guarantee coverage required for goods in transit across Cambodian territory. |
| **Customs Valuation Adjustment by Officer (`CVDS` / Method 2–6)** | **System-Recalculated Upon Valuation Update** | When a customs officer or declarant adjusts the unit value or adds a valuation uplift in the **Valuation Note** (`tab-valuation-note`) or **CVDS Tab** (`tab-cvds`), ASYCUDA World automatically recalculates **Dutiable Customs Value (KHR)** in Box 46. |

## Important Rule for Declarants

- **Read-Only / System-Computed Field:** In standard ASYCUDA World operations, declarants **do not manually type** a number directly into Box 46. Instead, declarants enter the foreign-currency invoice price in Box 42 (`Item Commercial Price (Foreign Currency)`) and the freight/insurance/ancillary costs in the **Valuation Note** (`tab-valuation-note`). ASYCUDA World then computes and populates **Dutiable Customs Value (KHR)** automatically.
- **Must Always Be Greater Than Zero (`> 0`):** A SAD cannot be registered or assessed if **Dutiable Customs Value (KHR)** in Box 46 is `0` or negative. Even for free-of-charge commercial samples, warranty replacements, or humanitarian donations, a fair customs value (`CIF` in `KHR`) must be declared in Box 42 so that Box 46 reflects the true dutiable/statistical value.

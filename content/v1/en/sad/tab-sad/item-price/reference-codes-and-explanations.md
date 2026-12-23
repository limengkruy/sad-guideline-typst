Box 42 (**42 - Item Price**) is a quantitative monetary field and does not use reference lookup codes. However, its mathematical interaction with the **Valuation Note (`tab-valuation-note`)** and Box 46 (**46 - Statistical / Customs Value**) follows standard formulas:

### Mathematical Relationship Between Box 42, the Valuation Note, and Box 46

| Incoterms Group (Box 20) | Meaning of Box 42 (`Item Commercial Price`) | Valuation Note Adjustments (`tab-valuation-note`) | Resulting Customs Value in Box 46 (`KHR`) |
| :--- | :--- | :--- | :--- |
| **`CIF` / `CIP` / `DAP` / `DDP`** | Includes cost of goods, international freight, and insurance to the Cambodian port/place of entry. |Add any unincluded dutiable assists/royalties; deduct post-importation inland transport if separately identified. | $\text{Box 46} = (\text{Box 42} \times \text{Box 23}) + \text{Adjustments (KHR)}$ |
| **`FOB` / `FCA` / `FAS`** | Cost of goods loaded at the foreign port of export (excludes international ocean/air freight and insurance). | **Must add** apportioned international Freight and Insurance to the Cambodian frontier. | $\text{Box 46} = (\text{Box 42} \times \text{Box 23}) + \text{Apportioned Freight (KHR)} + \text{Apportioned Insurance (KHR)}$ |
| **`EXW`** | Ex-Works factory price (excludes foreign inland pickup, export loading, international freight, and insurance). | **Must add** foreign inland transport/loading, international Freight, and Insurance. | $\text{Box 46} = (\text{Box 42} \times \text{Box 23}) + \text{Foreign Inland/Freight/Insurance (KHR)}$ |
| **Exports (`EX 1` under `FOB`)** | `FOB` export invoice value of the item in foreign currency. | Converted directly at Box 23 exchange rate. | $\text{Box 46} = \text{Box 42} \times \text{Box 23}$ |

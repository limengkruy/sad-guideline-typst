### Example 1: Standard Duty-Paid Commercial Import with Cascading `COP`, `SOP`, and `VOP` (`example1.json`)

**Scenario:** An importer declares an item of consumer electronics with a Dutiable Customs Value (Box 46) of **`100,000,000 KHR`**, subject to **7% Customs Duty (`COP`)**, **10% Special Tax (`SOP`)**, and **10% Value Added Tax (`VOP`)** under regime `4000 000`:
- `COP`: Base `100,000,000 KHR` $\times 7\% = 7,000,000\text{ KHR}$ (`MP = "1"`)
- `SOP`: Base $(100,000,000 + 7,000,000) = 107,000,000\text{ KHR} \times 10\% = 10,700,000\text{ KHR}$ (`MP = "1"`)
- `VOP`: Base $(100,000,000 + 7,000,000 + 10,700,000) = 117,700,000\text{ KHR} \times 10\% = 11,770,000\text{ KHR}$ (`MP = "1"`)
- **Total Item Taxes Payable (KHR):** $7,000,000 + 10,700,000 + 11,770,000 = \mathbf{29,470,000\text{ KHR}}$

- **Item Tax Assessment Grid:** 3 rows (`COP`, `SOP`, `VOP`)
- **Total Item Taxes Payable (KHR):** `29470000`
- **Item Taxes Mode of Payment:** `1`

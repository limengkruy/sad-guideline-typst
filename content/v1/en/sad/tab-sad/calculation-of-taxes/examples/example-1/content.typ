=== Example 1: Standard Duty-Paid Commercial Import with Cascading `COP`, `SOP`, and `VOP` (`example1.json`)
#strong[Scenario:] An importer declares an item of consumer electronics with a Dutiable Customs Value (Box 46) of #strong[`100,000,000 KHR`], subject to #strong[7% Customs Duty (`COP`)], #strong[10% Special Tax (`SOP`)], and #strong[10% Value Added Tax (`VOP`)] under regime `4000 000`:

- `COP`: Base `100,000,000 KHR` $times 7 % = 7\,000\,000 upright(" KHR")$ (`MP = "1"`)

- `SOP`: Base $\(100\,000\,000 + 7\,000\,000\)= 107\,000\,000 upright(" KHR") times 10 % = 10\,700\,000 upright(" KHR")$ (`MP = "1"`)

- `VOP`: Base $\(100\,000\,000 + 7\,000\,000 + 10\,700\,000\)= 117\,700\,000 upright(" KHR") times 10 % = 11\,770\,000 upright(" KHR")$ (`MP = "1"`)

- #strong[Total Item Taxes Payable (KHR):] $7\,000\,000 + 10\,700\,000 + 11\,770\,000 = bold(upright(29\,470\,000 upright(" KHR")))$

- #strong[Item Tax Assessment Grid:] 3 rows (`COP`, `SOP`, `VOP`)

- #strong[Total Item Taxes Payable (KHR):] `29470000`

- #strong[Item Taxes Mode of Payment:] `1`

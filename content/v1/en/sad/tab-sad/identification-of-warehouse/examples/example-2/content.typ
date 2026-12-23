=== Example 2: Ex-Warehouse Clearance for Domestic Consumption (`example2.json`)
#strong[Scenario:] Three months later, the distributor sells 5 vehicles from the bonded warehouse to domestic customers and lodges an `IM 4` ex-warehouse declaration (`CPC 4071 000`) referencing the original `IM 7` declaration in Box 40 to pay the import duties and taxes.

- #strong[Customs Bonded Warehouse Code:] `"WHPNH015"`
- #strong[Authorized Warehousing Period (Days):] `0`

#strong[Why this is correct:] On an ex-warehouse clearance (`CPC 4071`), the declarant must specify the exact #strong[Customs Bonded Warehouse Code] (`"WHPNH015"`) so ASYCUDA World deducts the 5 vehicles from that warehouse's bonded stock balance, while #strong[Authorized Warehousing Period (Days)] is `0` because the goods are exiting bonded storage into free circulation.

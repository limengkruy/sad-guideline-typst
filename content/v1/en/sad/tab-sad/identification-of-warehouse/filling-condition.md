## Regime-Dependent Completion Rules

**Box 49 (Identification of Warehouse)** is strictly conditional on the **Declaration Model (Box 1)** and the **Customs Procedure Code (Box 37)**. It is **mandatory** for all customs warehousing entries and ex-warehouse clearances, and **must be left blank** for direct clearances that do not involve a customs bonded warehouse.

### Customs Bonded Warehouse Code

| Declaration Scenario | Box 1 & Box 37 (`CPC`) | Filling Status | Operational Requirement |
| :--- | :--- | :--- | :--- |
| **Entry into a Customs Bonded Warehouse** | `IM 7` (`CPC 7100`, `7200`, `7300`) | **Mandatory** | Must enter the active GDCE license code of the customs bonded warehouse receiving the goods. |
| **Clearance for Home Consumption from a Bonded Warehouse** | `IM 4` (`CPC 4071`, `4072`) | **Mandatory** | Must enter the exact **Customs Bonded Warehouse Code** from which the goods are being withdrawn (matching the previous `IM 7` declaration in Box 40). |
| **Re-Export from a Customs Bonded Warehouse** | `EX 3` (`CPC 3171`) | **Mandatory** | Must enter the bonded warehouse code from which the goods are being re-exported (including duty-free shop sales/transfers). |
| **Warehouse-to-Warehouse Transfer** | `IM 7` (`CPC 7171`) | **Mandatory** | Enter the receiving warehouse code in Box 49 (and the previous warehouse code in Box 44 `Additional Warehouse Code` / Box 40). |
| **Direct Import (`IM 4`, `CPC 4000`) or Outright Export (`EX 1`, `CPC 1000`)** | `IM 4 (4000)` / `EX 1 (1000)` | **Leave Blank (`""`)** | Must remain empty when goods are cleared directly from a port/border temporary storage facility without entering a customs bonded warehouse regime. |

### Authorized Warehousing Period (Days)

| Declaration Scenario | Box 1 & Box 37 (`CPC`) | Filling Status | Operational Requirement |
| :--- | :--- | :--- | :--- |
| **Entry into a Customs Bonded Warehouse (`IM 7`)** | `IM 7` (`CPC 7100`) | **Mandatory** | Enter the authorized storage duration in calendar days (e.g., `180`, `365`, or `730` days under Prakas No. 106 MEF). |
| **Ex-Warehouse Clearance (`CPC 4071` / `3171`)** | `IM 4 (4071)` / `EX 3 (3171)` | **Conditional / `0` or Remaining Days** | Usually `0` (or left unset/defaulted by system) when withdrawing goods from the warehouse into free circulation or re-export. |
| **Direct Import / Export (`CPC 4000` / `1000`)** | `IM 4 (4000)` / `EX 1 (1000)` | **Leave Blank / `0`** | Not applicable to non-warehousing declarations. |

## Customs-Reserved Transit Control Field

**Box C (Office of Departure)** is an **official customs control field** applicable to **Customs Transit declarations (`IM 8` / `TR 8`, e.g., `CPC 8000`)**. During initial SAD preparation by the declarant or customs broker, it is left blank (`""`) or populated by the customs officer at the Office of Departure during transit validation and release.

### Departure Office Control Endorsement

| Declaration Scenario | Box 1 & Box 37 (`CPC`) | Actor Responsible | Filling Status and Condition |
| :--- | :--- | :--- | :--- |
| **National or International Customs Transit (`IM 8` / `TR 8`)** | `IM 8` / `TR 8` (`CPC 8000`) | **Customs Officer at Office of Departure** (Initial declarant input: `""` or pre-filled seal/route note if instructed) | **Mandatory at Transit Dispatch:** Completed by the customs officer at the departure office upon verifying the transit guarantee, affixing customs seals (`សៀលគយ` / `e-Seal`), and authorizing departure toward the Office of Destination (Box 53). |
| **Direct Import for Home Consumption (`IM 4`)** | `IM 4` (`CPC 4000`, `4071`) | Declarant / Customs Officer | **Leave Blank (`""`)** - Direct imports cleared at the office of entry do not involve a transit movement from an Office of Departure to an Office of Destination. |
| **Outright Export (`EX 1`) or Temporary Export (`EX 2`)** | `EX 1` (`CPC 1000`) / `EX 2` | Declarant / Customs Officer | **Leave Blank (`""`)** - Standard export clearances are endorsed in **Box D (`Control by Office of Destination`)** and the Assessment/Release module, not Box C. |
| **Entry into Customs Bonded Warehouse (`IM 7`) at Port of Entry** | `IM 7` (`CPC 7100`) | Declarant / Customs Officer | **Leave Blank (`""`)** unless the goods are first moved under a transit procedure (`CPC 8000`) from the border to an inland bonded warehouse. |

## Key Rule for Declarants

- When preparing a draft SAD in ASYCUDA World, customs brokers and declarants should **leave `Departure Office Control Endorsement` blank (`""`)** on non-transit declarations, and on transit declarations (`IM 8` / `TR 8`) allow the customs officer at the Office of Departure to enter the official seal, time-limit, and dispatch endorsement during physical/documentary release.

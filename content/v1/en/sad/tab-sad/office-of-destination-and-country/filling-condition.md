## Regime-Specific Completion Requirements

**Box 53 (Office of Destination and Country)** is **mandatory for all Customs Transit declarations (`IM 8` / `TR 8`, e.g., `CPC 8000`)** and **must be left blank (`""`)** for all non-transit customs regimes (such as direct imports `IM 4`, outright exports `EX 1`, temporary admission `IM 5`, and bonded warehousing `IM 7` at the office of entry).

### Office of Destination Code

| Declaration Scenario | Box 1 & Box 37 (`CPC`) | Filling Status | Condition and Operational Requirement |
| :--- | :--- | :--- | :--- |
| **Inland National Transit (Border/Seaport to Inland ICD or SEZ)** | `IM 8` (`CPC 8000`) | **Mandatory** | Enter the 5-character GDCE customs office code of the inland dry port (`ICD`), Special Economic Zone (`SEZ`), or inland customs branch where the transit ends and subsequent clearance (`IM 4` or `IM 5`) will occur. |
| **Outward National Transit (Inland Factory/SEZ to Border/Seaport for Export)** | `EX 8` / `TR 8` (`CPC 8000`) | **Mandatory** | Enter the GDCE customs office code of the final border checkpoint or seaport of exit (e.g., `KHSHV`, `KHBVT`, `KHPPT`). |
| **International Through-Transit (Border-to-Border Across Cambodia)** | `TR 8` (`CPC 8000`) | **Mandatory** | Enter the GDCE customs office code of the Cambodian border exit checkpoint (e.g., `KHPPT` when entering at `KHBVT`), or the partner ASEAN destination office code under ACTS. |
| **Direct Import (`IM 4`), Outright Export (`EX 1`), or Bonded Warehousing (`IM 7`)** | `IM 4 (4000)` / `EX 1 (1000)` / `IM 7 (7100)` | **Leave Blank (`""`)** | Must remain empty when goods are cleared at the office of lodgement without a customs transit procedure. |

### Office of Destination Name

- **Conditional (Auto-Populated for Transit):** Automatically populated by ASYCUDA World whenever a valid **Office of Destination Code** is selected for a transit declaration; remains blank (`""`) for non-transit declarations.

### Country of Destination Office Code

- **Mandatory for Transit (`IM 8` / `TR 8`):** Enter or confirm the 2-letter ISO country code (`"KH"` for any Cambodian inland or border destination office; or partner country code under ACTS). Leave blank (`""`) for non-transit declarations.

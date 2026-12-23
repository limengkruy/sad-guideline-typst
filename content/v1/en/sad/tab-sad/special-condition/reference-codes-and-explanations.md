**13 - Special Conditions** combines an optional reference code lookup from the GDCE ASYCUDA World configuration with a standardized calendar deadline field for temporary regimes.

### Special Condition Code (`Special Condition Code`)

| Field Value | Meaning & Operational Context |
|---|---|
| *(Blank `""`)* | Standard customs processing (default for regular import, export, warehousing, and transit declarations). |
| Active GDCE Special Condition Code (e.g., `SC01` / system-configured code from dropdown) | Used only when a specific special clearance condition code is active in the live ASYCUDA World dropdown list and authorized by GDCE for the consignment (such as designated priority or special temporary clearance arrangements). *(Note: Always select from the live ASYCUDA World dropdown list rather than typing unverified codes.)* |

### Return / Re-export Date (`Return / Re-export Date`)

| Regime in Box 1 | Date Format | Operational Rule |
|---|---|---|
| `IM 5` (Temporary Admission) | `DD/MM/YYYY` | Mandatory re-exportation deadline granted by GDCE (typically up to 12 months from importation or as specified in the authorization letter, e.g., `18/03/2026`). |
| `EX 2` (Temporary Export) | `DD/MM/YYYY` | Mandatory return/re-importation deadline granted by GDCE for goods sent abroad temporarily for repair, exhibition, or processing. |
| `IM 4`, `EX 1`, etc. | *(Blank `""`)* | Not applicable for definitive import or export regimes. |

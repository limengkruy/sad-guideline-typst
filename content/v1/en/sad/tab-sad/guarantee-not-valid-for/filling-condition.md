| Sub-field Title | Condition | Applicable Regimes & Scenarios |
| :--- | :--- | :--- |
| **Transit Guarantee Type Code** | **Conditional (Mandatory for Transit)** | **Mandatory** on all **Customs Transit Declarations (`IM 8` / `TR 8`, e.g., `CPC 8000`)** to identify the transit security guarantee mechanism or registered transit bond account. **Left blank (`""`)** on standard import (`IM 4`), export (`EX 1`), and non-transit declarations. |

### Scenario-Specific Rules

1. **National or International Customs Transit (`IM 8` / `TR 8`, `CPC 8000`):**
   - Select or enter the authorized **Transit Guarantee Type Code** (or registered transit guarantee account reference) in Box 52 covering the suspended duties and taxes calculated in Box 47.
2. **Transit Under Customs Escort / Guarantee Waiver:**
   - When GDCE authorizes transit under physical **Customs Escort (`អមដំណើរដោយមន្ត្រីគយ`)** or a statutory guarantee waiver (such as diplomatic/governmental cargo or approved SEZ/ICD operator arrangements), select the corresponding Guarantee Waiver / Escort code (`0` / `GW`) in **Transit Guarantee Type Code**.
3. **Standard Non-Transit Declarations (`IM 4`, `EX 1`, `IM 7`):**
   - Leave **Transit Guarantee Type Code** blank `""`.

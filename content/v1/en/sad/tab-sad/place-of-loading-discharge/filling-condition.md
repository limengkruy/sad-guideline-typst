| Sub-field Title | Condition | Applicable Regimes & Scenarios |
| :--- | :--- | :--- |
| **Place of Loading/Discharge Code** | **Mandatory** | Required on **all** import (`IM`), export (`EX`), and transit (`TR`) declarations processed in ASYCUDA World to identify the Cambodian port, airport, or border point of discharge (on import) or loading (on export). |
| **Place of Loading/Discharge Name** | **Auto-populated / Mandatory** | Automatically populated by ASYCUDA World upon entering a valid **Place of Loading/Discharge Code** from the UN/LOCODE reference table, or entered manually if an unlisted location code is authorized. |

### Scenario-Specific Rules

1. **Import Declarations (`IM 4`, `IM 5`, `IM 6`, `IM 7`, `IM 8`):**
   - Enter the UN/LOCODE of the **Cambodian port, airport, dry port, or land border checkpoint** where the imported goods are unloaded (discharged) from the active means of transport crossing the border (e.g., `KHKOS` for Sihanoukville Autonomous Port, `KHPNH` for Phnom Penh Autonomous Port / Techo International Airport, `KHBAV` for Bavet International Border Checkpoint, or `KHPOP` for Poipet International Border Checkpoint).
2. **Export Declarations (`EX 1`, `EX 2`, `EX 3`):**
   - Enter the UN/LOCODE of the **Cambodian port, airport, dry port, or land border checkpoint** where the goods are loaded onto the active means of transport departing Cambodia.
3. **Customs Transit & Inland Dry Port Clearance:**
   - When goods arrive at a seaport or land border and move under customs transit to an inland clearance depot (ICD) or dry port in Phnom Penh, Box 27 records the place of discharge/unloading in accordance with the manifest and office of clearance rules.

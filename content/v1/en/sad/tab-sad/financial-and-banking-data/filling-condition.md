| Sub-field Title | Condition | Applicable Regimes & Scenarios |
| :--- | :--- | :--- |
| **Bank Code** | **Conditional / Optional** | Required when commercial payment is settled through a licensed bank in Cambodia (e.g., under a Documentary Letter of Credit `L/C`, Bank Guarantee, or required trade finance monitoring) or when mandated by GDCE instructions. Optional/blank for non-commercial shipments without financial settlement. |
| **Terms of Payment Code** | **Conditional / Mandatory for Commercial Sales** | Required when commercial payment terms are declared in Box 28 (e.g., `1` = Letter of Credit L/C, `2` = Telegraphic Transfer T/T, `3` = Cash). |
| **Payment Terms Description** | **Auto-populated** | Automatically populated by ASYCUDA World based on the selected **Terms of Payment Code**, or entered manually if authorized. |
| **Bank Name** | **Auto-populated** | Automatically populated by ASYCUDA World when a valid **Bank Code** is selected. |
| **Bank Branch Code** | **Conditional / Optional** | Entered when a specific branch of the commercial bank is designated for the transaction. |
| **Bank File / L/C Reference** | **Conditional** | Mandatory when **Terms of Payment Code** is `1` (Letter of Credit `L/C`) or when a bank remittance / guarantee reference number is available at the time of declaration. |

### Scenario-Specific Rules

1. **Commercial Imports/Exports Paid via Letter of Credit (`L/C`):**
   - Select the issuing/advising bank's **Bank Code**, select `1` in **Terms of Payment Code**, verify the auto-populated **Bank Name** and **Payment Terms Description**, enter the **Bank Branch Code** (if applicable), and enter the exact `L/C` number in **Bank File / L/C Reference**.
2. **Commercial Imports/Exports Paid via Telegraphic Transfer (`T/T`):**
   - Select the remitting/receiving bank's **Bank Code**, select `2` in **Terms of Payment Code**, and enter the bank remittance reference or contract payment reference in **Bank File / L/C Reference** if available.
3. **Free-of-Charge Shipments, Diplomatic Goods, and Humanitarian Aid:**
   - Where no financial settlement occurs (e.g., Box 24 Nature of Transaction is `30` for gifts/grants/samples), Box 28 may be left blank or completed with the non-payment code if applicable.

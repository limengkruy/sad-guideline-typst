| Sub-field Title | Condition | Applicable Regimes & Scenarios |
| :--- | :--- | :--- |
| **HS Commodity Code (8-digit)** | **Mandatory** | Required for **every item** on all import (`IM`), export (`EX`), and transit (`TR`) declarations in ASYCUDA World. |
| **National Precision Code 2** | **Mandatory** | Required for **every item** in ASYCUDA World. Entered as `00` when the 8-digit AHTN code has a single national tariff rate, or a specific 2-digit sub-code (`01`, `02`, etc.) when the national tariff schedule subdivides the 8-digit code (e.g., for used vs. new motor vehicles or varying Special Tax brackets). |
| **National Precision Code 3** | **Conditional / Optional** | Entered only when the active ASYCUDA World national tariff table requires a third precision sub-code for the declared commodity; otherwise left blank `""`. |
| **National Precision Code 4** | **Conditional / Optional** | Entered only when required by a specific national tariff control measure; otherwise left blank `""`. |
| **National Precision Code 5** | **Conditional / Optional** | Entered only when required by a specific national tariff control measure; otherwise left blank `""`. |

### Scenario-Specific Rules

1. **Standard Commercial Goods Without National Sub-division:**
   - Enter the 8-digit AHTN code in **HS Commodity Code (8-digit)** (e.g., `84713020` for portable automatic data processing machines / laptops) and enter `00` in **National Precision Code 2**, leaving **National Precision Code 3**, **National Precision Code 4**, and **National Precision Code 5** blank `""`.
2. **Commodities With National Sub-divisions (e.g., Motor Vehicles, Petroleum, Beverages, Excise Goods):**
   - Select the exact **National Precision Code 2** (e.g., `01`, `02`, `03`) corresponding to the specific national sub-classification (such as vehicle model year bracket, engine displacement tier, or special tax rate tier) from the ASYCUDA World tariff lookup (`F9`).
3. **Goods Subject to Advance Ruling on Tariff Classification:**
   - When GDCE has issued a formal **Advance Ruling on Tariff Classification** for the product, the declarant must declare the exact 8-digit HS code and national precision code specified in that ruling and reference the ruling number in Box 44 / Attached Documents.

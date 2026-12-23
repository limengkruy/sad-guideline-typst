| Sub-field Title | Condition | Applicable Regimes & Scenarios |
| :--- | :--- | :--- |
| **Transport Document / Previous Declaration No.** | **Mandatory** | Required for **every item** on all import (`IM`), export (`EX`), and transit (`TR`) declarations in ASYCUDA World. |
| **Transport Document Issue Date** | **Mandatory / Conditional** | Required when referencing a Bill of Lading (`B/L`), Air Waybill (`AWB`), Road Consignment Note, or Previous SAD registration date. |
| **Split / Line Indicator (S/L)** | **Conditional / Optional** | Required when performing a partial/split clearance of a transport document (`S`) or when writing off a specific item line number (`1`, `2`, `3`, etc.) of a previous multi-item SAD; left blank `""` for standard full-waybill clearance. |

### Scenario-Specific Rules

1. **Direct Import or Export Following No Previous Customs Regime (`CPC 4000`, `5100`, `7100`, `1000`, `2100` - Previous Regime = `00`):**
   - Enter the **Bill of Lading (`B/L`)**, **Air Waybill (`AWB`)**, or **Road Cargo Manifest** reference number in **Transport Document / Previous Declaration No.** and its issuance date in **Transport Document Issue Date**.
2. **Clearance Out of a Suspense Regime (`CPC 4071`, `3171`, `4051`, `3151`, `1021` - Previous Regime $\ne$ `00`):**
   - When the last two digits of the **Extended Procedure Code (4-digit)** in Box 37 indicate a previous customs regime (e.g., `71` for Bonded Warehouse or `51` for Temporary Admission), enter the **Previous SAD Registration Number** (e.g., `KHSHV 2025 I 14520`) in **Transport Document / Previous Declaration No.**, its registration date in **Transport Document Issue Date**, and the specific item line number of that previous SAD (e.g., `1`) in **Split / Line Indicator (S/L)**.
3. **Partial / Split Clearance of a Single Bill of Lading:**
   - When only a portion of a Bill of Lading is cleared on the current SAD, enter the split indicator in **Split / Line Indicator (S/L)** in accordance with the ASYCUDA World manifest split procedure.

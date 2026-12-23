### Step-by-Step Verification Method

Because Box 47 (**47 - Calculation of Taxes**) is **system-calculated** by ASYCUDA World's tariff and taxation engine, declarants do not manually type tax amounts. Instead, declarants must verify the calculated tax grid using the following steps:

1. **Verify Upstream Input Fields Driving Box 47:**
   - **Box 33 (`33 - Commodity Code (HS)`):** Confirm the 8-digit AHTN code and 2-digit National Precision Code (`00`, `01`, etc.).
   - **Box 36 (`36 - Tariff Preference`):** Confirm whether `NORMAL` (MFN) or an FTA preference code (`ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`) is selected.
   - **Box 37 (`37 - Customs Procedure`):** Confirm the 4-digit Extended Procedure Code (e.g., `4000`) and 3-digit National Procedure Code (e.g., `000` for duty-paid or `030` for QIP exemption).
   - **Box 41 (`41 - Supplementary Units`) & Box 46 (`46 - Customs / Statistical Value (KHR)`):** Confirm the supplementary quantity and the calculated dutiable customs value in `KHR`.
2. **Review Item Tax Assessment Grid, Total Item Taxes Payable (KHR), and Item Taxes Mode of Payment:**
   - Verify each row in **Item Tax Assessment Grid** (`COP`, `SOP`, `AT`, `VOP`, `EXP`) against Cambodia's statutory cascading tax formulas:
     1. **Customs Duty (`COP`):**
        $$\text{COP} = \text{Customs Value (Box 46)} \times \text{CD Rate}$$
     2. **Special Tax (`SOP`):**
        $$\text{SOP} = (\text{Customs Value (Box 46)} + \text{COP}) \times \text{ST Rate}$$
     3. **Additional Tax on Petroleum (`AT`, if applicable):**
        $$\text{AT} = \text{Liters (Box 41)} \times \text{Specific Rate per Liter} \times \text{Exchange Rate (Box 23)}$$
     4. **Value Added Tax (`VOP`):**
        $$\text{VOP} = (\text{Customs Value (Box 46)} + \text{COP} + \text{SOP} + \text{AT}) \times 10\%$$
   - Confirm that **Total Item Taxes Payable (KHR)** equals the sum of all tax rows with `MP = "1"` and that **Item Taxes Mode of Payment** reflects the correct payment mode (`"1"` or `"0"`).

### Data Validation Rules

| Sub-field Title | Data Type | Format / Structure | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Item Tax Assessment Grid** | `list` | Array of tax objects (`type`, `tax-base`, `rate`, `amount`, `mp`) | Each row is validated against the active `TAR.TAB` and `CPC` taxation rules in ASYCUDA World. Tax bases and amounts are non-negative numbers in `KHR`. |
| **Total Item Taxes Payable (KHR)** | `number` | Non-negative integer/number (`>= 0`) in `KHR` | Must equal $\sum \text{amount}_k$ for all rows in **Item Tax Assessment Grid** where `mp == "1"`. |
| **Item Taxes Mode of Payment** | `text` | Single character code (`"1"` or `"0"`) | Must be `"1"` when payable taxes are assessed (`Total Item Taxes Payable (KHR) > 0`), or `"0"` when exempted/suspended. |

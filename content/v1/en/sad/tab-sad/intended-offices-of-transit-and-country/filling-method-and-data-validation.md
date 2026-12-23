### Step-by-Step Filling Method

1. **Verify Whether the Declaration Is a Customs Transit SAD (`IM 8` / `TR 8`):**
   - Check Box 1 (`Declaration Model`) and Box 37 (`Extended Procedure Code = 8000`). If the declaration is not a transit SAD, leave **Intended Transit Offices & Route Countries** blank `""`.
2. **Enter Intended Transit Offices & Route Countries:**
   - For transit declarations, enter or select the planned intermediate customs checkpoints, designated highway route, and 2-letter ISO country codes in **Intended Transit Offices & Route Countries** (for example: `KHSHV01 - NR4/PPSHV Expressway - NR1 - KHBAV01 (KH/VN)`).

### Data Validation Rules

| Sub-field Title | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Intended Transit Offices & Route Countries** | `text` | 0 to 100 alphanumeric characters | Optional (`""` on non-transit SADs). On transit SADs (`IM 8` / `TR 8`), must reference valid GDCE customs office codes / approved transit corridors consistent with Box C (Office of Departure) and Box 53 (Office of Destination). |

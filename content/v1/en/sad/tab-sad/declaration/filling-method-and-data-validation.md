Each of the three sub-boxes in **1 - DECLARATION** is populated from controlled ASYCUDA World reference lists that enforce strict combination rules.

### Declaration Model (Sub-box 1)

Select the two-character alphabetic regime model from the dropdown list:
- **Data Type & Format:** Uppercase alphabetic string of 2 characters (`text`).
- **Valid Values:** Select `IM` for all importation procedures into Cambodia, `EX` for all exportation procedures out of Cambodia, or the applicable transit model code (`TT` / `TR`) for customs transit operations.
- **Validation:** Must match an active declaration model in the GDCE ASYCUDA World configuration.

### General Procedure Code (Sub-box 2)

Select the single-digit numerical code that identifies the general customs procedure within the chosen declaration model:
- **Data Type & Format:** Single-digit integer (`number`, values `1` through `9`).
- **Valid Values:**
  - Under `IM`: `4` (Entry for home use), `5` (Temporary admission), `6` (Re-importation), `7` (Entry into customs warehouse / Free Zone / SEZ), `8` (Customs transit / transshipment), or `9` (Other specific import procedures).
  - Under `EX`: `1` (Permanent / outright export), `2` (Temporary export), or `3` (Re-exportation).
- **Validation:** ASYCUDA World validates that the selected digit is permitted for the **Declaration Model (Sub-box 1)** code. For example, selecting `1` under `IM` or `4` under `EX` is rejected as an invalid model-procedure combination.

### Transit/Sub-Model Code (Sub-box 3)

Select or verify the transit sub-model code when declaring goods under a customs transit procedure:
- **Data Type & Format:** Alphanumeric string (`text`, typically 2 characters such as `T1` or `TR`), or empty string (`""`) when not applicable.
- **Validation:** Conditional business-rule validation ensures that **Transit/Sub-Model Code (Sub-box 3)** is populated only for transit declarations and remains blank for standard import (`IM 4`, `IM 5`, `IM 6`, `IM 7`) and export (`EX 1`, `EX 2`, `EX 3`) regimes.

Before proceeding to Box 2, confirm that the combined regime code (such as `IM 4` or `EX 1`) matches the intended customs treatment and the first two digits of the extended procedure code to be entered in Box 37 (`Procedure`).

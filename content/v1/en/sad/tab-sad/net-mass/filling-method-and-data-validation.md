## Step-by-Step Filling Guide

### Net Mass (kg)

1. **Extract Item Net Weight from Packing List**: Locate the net weight (`N.W.` or `Net Weight`) for the specific commodity item on the Commercial Invoice and Packing List.
2. **Convert Non-Kilogram Units to Kilograms (`kg`)**:
   - **Metric Tons (`MT` / `T`)**: Multiply by `1,000` (e.g., `24.5 MT` = `24500`).
   - **Grams (`g`)**: Divide by `1,000` (e.g., `450 g` = `0.45`).
   - **Pounds (`lb` / `lbs`)**: Multiply by `0.453592` (e.g., `1,000 lbs` = `453.592`).
3. **Enter Pure Numeric Value**: Type the numeric value in `Net Mass (kg)` without thousands separators (no commas) and without unit text (`kg`). Use a period (`.`) for decimals where needed (up to 3 decimal places).
4. **Verify Against Box 35 (`Gross Mass (kg)`)**: Confirm that the entered `Net Mass (kg)` is less than or equal to the item's `Gross Mass (kg)` in **Box 35**.

---

## Data Validation Rules

| Validation Check | ASYCUDA World System Rule | Error / Rejection Behavior |
| :--- | :--- | :--- |
| **Data Type & Format** | Positive numeric value (`number`, integer or decimal up to 3 decimal places); no commas or unit symbols. | Input mask blocks non-numeric characters. |
| **Strictly Positive (`> 0`)** | `Net Mass (kg)` must be strictly greater than `0` (minimum `0.001`). | Hard error: `"Net mass must be greater than zero"` if `0`, negative, or blank. |
| **Box 38 vs. Box 35 Comparison** | `Net Mass (kg)` (Box 38) $\le$ `Gross Mass (kg)` (Box 35). | Hard error: `"Net mass cannot exceed gross mass"` if Box 38 is greater than Box 35. |
| **CVDS Unit Price Check (`USD/kg`)** | The system divides the item customs value (**Box 42** / **Box 46**) by `Net Mass (kg)` (or supplementary unit in **Box 41**) and compares the unit price against the GDCE reference database. | Triggers a selectivity valuation alert if an erroneous net weight artificially distorts the unit price per kilogram. |

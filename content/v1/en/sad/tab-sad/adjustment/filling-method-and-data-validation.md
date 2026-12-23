## Step-by-Step Filling Guide

### Valuation Adjustment Factor

1. **Standard Declarations (Default Mode)**:
   - When completing the item segment, verify that `Valuation Adjustment Factor` displays the default value of `1` (rendered as `1` or `1.000` on the SAD form).
   - Enter all standard CIF additions (external freight, insurance, other charges) in the **Valuation Note** tab.
2. **Declarations With a Specific Adjustment Coefficient**:
   - If the importer holds a formal GDCE Advance Ruling on Valuation, a related-party transfer price uplift agreement, or an assessment instruction specifying a multiplicative adjustment coefficient (for example, a 5% uplift factor = `1.05`), verify or enter the exact decimal coefficient (e.g., `1.05`) in `Valuation Adjustment Factor` (or in the corresponding **Valuation Note** adjustment field).
3. **Verify Dutiable Customs Value in Box 46**:
   - Confirm that **Box 46 (Customs / Statistical Value (KHR))** accurately reflects the adjusted dutiable value in Khmer Riel.

---

## Data Validation Rules

| Validation Check | ASYCUDA World System Rule | Error / Rejection Behavior |
| :--- | :--- | :--- |
| **Data Type & Format** | Positive numeric value (`number`, integer or decimal up to 3–4 decimal places, e.g., `1`, `1.000`, `1.05`, `1.10`). | Rejects non-numeric characters, negative numbers, or zero (`0`). |
| **Non-Zero Requirement** | `Valuation Adjustment Factor` cannot be `0` on a dutiable declaration, as a zero multiplier would zero out the customs value in **Box 46**. | System enforces a positive factor (`> 0`). |
| **Synchronization with Valuation Note & Box 46** | Any factor other than `1` (`1.000`) must be supported by the **Valuation Note** calculation and explanatory documentation in **Box 44**. | Unexplained manual modifications to Box 45 trigger customs officer review during assessment. |

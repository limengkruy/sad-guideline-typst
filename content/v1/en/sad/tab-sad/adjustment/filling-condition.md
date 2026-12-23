## Default System Behavior vs. Specific Adjustment Scenarios

In **ASYCUDA World**, **Box 45 (Valuation Adjustment)** is managed in conjunction with the **Valuation Note** tab:

| Declaration Scenario | Box 45 Status | Required / Default Value |
| :--- | :--- | :--- |
| **Standard Commercial Import (`IM`) with CIF or Apportioned Freight/Insurance** | **Auto-Populated Default** | Defaults to `1` (`1.000`). Do not overwrite unless instructed by a specific GDCE valuation ruling. |
| **Import Subject to a Multiplicative Valuation Uplift / Ruling Factor** | **Conditionally Updated** | Reflects the exact decimal adjustment coefficient (e.g., `1.05` for a 5% multiplicative uplift factor or `1.125` for a 12.5% adjustment factor) when configured via the **Valuation Note** or by customs valuation officers. |
| **Outright Export Declarations (`EX`) & Transit (`TR`)** | **Auto-Populated Default** | Defaults to `1` (`1.000`). |

---

## Field-Specific Conditions

### Valuation Adjustment Factor

1. **Preserve the Default `1` (`1.000`) for Standard Declarations**: Declarants should leave `Valuation Adjustment Factor` at its system default of `1` (`1.000`) whenever standard freight, insurance, and other additions are itemized in the **Valuation Note** tab.
2. **Distinction Between Box 45 Multiplier and Valuation Note Freight/Insurance Fields**: Standard additions for international freight, insurance, and local loading/handling under **Box 20 (Delivery Terms)** are entered in the dedicated freight/insurance fields of the **Valuation Note** tab—**not** by manually changing `Valuation Adjustment Factor` in Box 45 unless specifically instructed by GDCE.

## Purpose and Scope

**Box 45 (Valuation Adjustment)** on the item segment of the Single Administrative Document (SAD) in the **ASYCUDA World** system records the **Valuation Adjustment Coefficient / Factor** (`Valuation Adjustment Factor`) applied by the customs valuation engine when computing the item's dutiable customs value in **Box 46 (Customs / Statistical Value (KHR))**, in accordance with **Prakas No. 1447 MEF.BK** and **Prakas No. 387 MEF.BK**.

In standard commercial declarations where all additions and deductions to the invoice price (such as international freight, marine/air insurance, handling charges, royalties, assists, or trade discounts) are entered as monetary amounts or percentages in the **Valuation Note** tab (`tab-valuation-note-general` and `tab-valuation-note-item`), **Box 45** defaults automatically to **`1` (or `1.000`)**, representing a neutral 100% multiplier. However, when a specific multiplicative valuation adjustment factor is established under an official customs valuation ruling, related-party uplift decision, or Valuation Note configuration, **Box 45** displays or applies that exact decimal factor to scale the base value into the final dutiable customs value in **Box 46**.

---

## Core Sub-Field Overview

### Valuation Adjustment Factor

- **Data Type**: Positive numeric / decimal value (`number`, defaults to `1` / `1.000`)
- **Entry Method**: System-populated by default (`1` / `1.000`) from the **Valuation Note** calculation engine, or entered/updated when a specific multiplicative valuation adjustment coefficient is mandated by customs valuation rules.
- **Function**: Serves as the item-level multiplicative factor linking the converted invoice price (**Box 42** $\times$ **Box 23** exchange rate) and **Valuation Note** components to the final dutiable customs value in **Box 46**.

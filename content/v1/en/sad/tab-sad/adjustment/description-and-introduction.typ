== Purpose and Scope
#strong[Box 45 (Valuation Adjustment)] on the item segment of the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system records the #strong[Valuation Adjustment Coefficient / Factor] (`Valuation Adjustment Factor`) applied by the customs valuation engine when computing the item's dutiable customs value in #strong[Box 46 (Customs / Statistical Value (KHR))], in accordance with #strong[Prakas No. 1447 MEF.BK] and #strong[Prakas No. 387 MEF.BK].

In standard commercial declarations where all additions and deductions to the invoice price (such as international freight, marine/air insurance, handling charges, royalties, assists, or trade discounts) are entered as monetary amounts or percentages in the #strong[Valuation Note] tab (`tab-valuation-note-general` and `tab-valuation-note-item`), #strong[Box 45] defaults automatically to #strong[`1` (or `1.000`)], representing a neutral 100% multiplier. However, when a specific multiplicative valuation adjustment factor is established under an official customs valuation ruling, related-party uplift decision, or Valuation Note configuration, #strong[Box 45] displays or applies that exact decimal factor to scale the base value into the final dutiable customs value in #strong[Box 46].

#divider()

== Core Sub-Field Overview
=== Valuation Adjustment Factor
- #strong[Data Type]: Positive numeric / decimal value (`number`, defaults to `1` / `1.000`)
- #strong[Entry Method]: System-populated by default (`1` / `1.000`) from the #strong[Valuation Note] calculation engine, or entered/updated when a specific multiplicative valuation adjustment coefficient is mandated by customs valuation rules.
- #strong[Function]: Serves as the item-level multiplicative factor linking the converted invoice price (#strong[Box 42] $times$ #strong[Box 23] exchange rate) and #strong[Valuation Note] components to the final dutiable customs value in #strong[Box 46].

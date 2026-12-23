== Standard Values and Interpretation of `Valuation Adjustment Factor`
#strong[Box 45] does not use categorical lookup codes; it stores a #strong[numeric multiplier coefficient (`number`)]. The table below explains how standard and adjusted values in `Valuation Adjustment Factor` operate in #strong[ASYCUDA World]:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Factor Value in Box 45], [Percentage Equivalent], [Meaning and Operational Context],),
    table.hline(),
    [`1` (or `1.000`)], [#strong[100.0% (No Multiplicative Adjustment)]], [#strong[Standard Default]: Applied to \>99% of SAD item lines where the invoice price (plus any itemized freight/insurance/other charges in the #strong[Valuation Note] tab) is taken at 100% face value without a multiplicative scaling factor.],
    [`1.05` (or `1.050`)], [#strong[105.0% (+5.0% Uplift Factor)]], [#strong[5% Uplift Adjustment]: Applied when a formal valuation ruling or related-party transfer pricing agreement establishes a 5% upward adjustment coefficient on the declared invoice price.],
    [`1.08` (or `1.080`)], [#strong[108.0% (+8.0% Uplift Factor)]], [#strong[8% Uplift Adjustment]: Applied when an 8% dutiable royalty/license fee or valuation adjustment factor is assessed proportionally across the item line.],
    [`0.95` (or `0.950`)], [#strong[95.0% (-5.0% Allowable Discount Factor)]], [#strong[5% Deduction Factor]: Used only when an allowable 5% commercial discount is configured via the adjustment coefficient rather than already netted out on the Commercial Invoice line price.],
  )]
  , kind: table
  )

#divider()

== General Valuation Calculation Relationship
In the ASYCUDA World valuation engine, the dutiable customs value in #strong[Box 46 (`KHR`)] follows the relationship:

$ upright("Box 46 (Customs Value KHR)") = (upright("Box 42 (Item Price)") times upright("Box 23 (Exchange Rate)") times upright("Box 45 (Adjustment Factor)")) + upright("Apportioned CIF Additions (Valuation Note)") $

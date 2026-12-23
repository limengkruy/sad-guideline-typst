== Frequent Valuation Discrepancies in Box 46 and How to Resolve Them
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Symptom / Discrepancy in Box 46], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[`Dutiable Customs Value (KHR)` equals `FOB` invoice value instead of `CIF` on an import declaration]], [The declarant entered `FOB` in Box 20 (`Incoterms Code`) and entered the `FOB` price in Box 42, but forgot to enter international freight and insurance in the #strong[Valuation Note] (`tab-valuation-note`).], [Open the #strong[Valuation Note] (`tab-valuation-note`), enter the external freight and insurance charges in the General or Item segment, and recalculate the SAD so Box 46 includes full `CIF` costs in `KHR`.],
    [#strong[Double-counting of freight and insurance in Box 46 (`CIF` inflated)]], [The commercial invoice in Box 42 is already on a `CIF Sihanoukville` basis (`Box 20 = CIF`), but the declarant also entered freight and insurance a second time in the #strong[Valuation Note].], [If the commercial invoice total in Box 22 / Box 42 already includes international freight and insurance up to the Cambodian port of entry (`CIF`), do not re-enter external freight/insurance as positive additions in the Valuation Note.],
    [#strong[Unexpectedly high or low `Dutiable Customs Value (KHR)` across multi-item declarations]], [Header-level freight or insurance in the Valuation Note was apportioned by #strong[Gross Mass] (`Box 35`) or #strong[Value] (`Box 42`), and one item line had a data-entry typo in Box 35 or Box 42 (e.g., an extra zero).], [Check Box 35 (`Gross Mass (kg)`) and Box 42 (`Item Commercial Price (Foreign Currency)`) across all item lines. Correcting the weight or price typo will automatically rebalance the freight/insurance apportionment and fix Box 46.],
    [#strong[Box 46 displays `0` or fails validation on free-of-charge samples / replacements]], [The declarant entered `0` in Box 42 because the commercial invoice stated `"No Commercial Value - Free Sample"`.], [Under WTO and Cambodian Customs Valuation rules, every imported or exported item must have a positive customs value. Declare the fair market/transaction value of identical or similar goods on a pro-forma/customs invoice in Box 42 so Box 46 calculates a positive `KHR` value.],
    [#strong[Mismatch between Box 46 and `CVDS` approved customs value]], [During customs verification, the officer updated the unit customs value under Method 2/3/6 (`Box 43`), or the declarant agreed to a valuation uplift, but the Valuation Note uplift (`Additional Value` / `Adjustment`) was not refreshed.], [Update the #strong[Valuation Note] (`tab-valuation-note`) or #strong[Box 42 / Box 45] as instructed by the assessing officer and re-run the SAD assessment check so #strong[Dutiable Customs Value (KHR)] in Box 46 reflects the reassessed value.],
  )]
  , kind: table
  )

#strong[Box 45 (Valuation Adjustment)] operates as part of the ASYCUDA World valuation calculation chain:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 42 --- Item Price (`item-price`) & Box 23 --- Exchange Rate (`exchange-rate`)]], [The invoice item price in foreign currency (#strong[Box 42]) multiplied by the official weekly GDCE exchange rate (#strong[Box 23]) establishes the local-currency base price before #strong[Valuation Note] additions and the #strong[Box 45] adjustment factor are applied.], [#strong[Automated Formula]: Directly feeds into the calculation of #strong[Box 46].],
    [#strong[Valuation Note Tab (General & Item)]], [Additions and deductions declared in the #strong[Valuation Note] tab interact with `Valuation Adjustment Factor` in Box 45 to compute the total CIF customs value.], [#strong[System Synchronization]: Box 45 and the Valuation Note tab are synchronized automatically during SAD validation.],
    [#strong[Box 46 --- Customs / Statistical Value (KHR) (`statistical-value`)]], [#strong[Box 46] equals the system-calculated CIF customs value in Khmer Riel after applying #strong[Box 45 (`Valuation Adjustment Factor`)] and #strong[Valuation Note] additions/deductions.], [#strong[Locked Output]: Box 46 is automatically recalculated whenever Box 42, Box 45, or the Valuation Note changes.],
    [#strong[Box 43 --- Valuation Method (`valuation-method-code`) & CVDS Tab]], [When a valuation adjustment factor (`!= 1.000`) is applied due to a related-party uplift, royalty addition, or CVDS adjustment, #strong[Box 43] and #strong[Box 44 (`Item Remarks / Free Text`)] must reflect the legal basis of the adjustment.], [#strong[Audit Trail Check]: Verifying officers check Box 43, Box 44, and the CVDS tab whenever Box 45 deviates from `1.000`.],
    [#strong[Box 47 --- Calculation of Taxes]], [Because #strong[Box 46] forms the primary ad valorem tax base (`Tax Base`) for Customs Duty (`CD`), Special Tax (`ST`), and Value Added Tax (`VAT`) in #strong[Box 47], any change in #strong[Box 45] proportionally changes all ad valorem taxes in Box 47.], [#strong[Tax Assessment Impact]: Directly affects total duties and taxes payable.],
  )]
  , kind: table
  )

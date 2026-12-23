#strong[Box 43 (Valuation Method)] is cross-checked against commercial transaction, invoice price, and valuation tabs across the SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 24 --- Nature of Transaction (`transaction-code-1`)]], [Method `"1"` (Transaction Value) requires an actual sale of goods for export to Cambodia (e.g., code `1` in Box 24 first subdivision). If Box 24 declares free-of-charge gifts, aid, samples, or leased equipment (codes `3`, `4`, `6`, `9`), Method `"1"` cannot legally apply and an alternative method (`"2"`, `"3"`, or `"6"`) must be used.], [#strong[Valuation Audit Check]: Customs valuation officers verify that non-sale transactions do not falsely claim Method `"1"`.],
    [#strong[Box 42 --- Item Price (`item-price`) & Box 46 --- Customs Value (`statistical-value`)]], [Under Method `"1"`, the item price in #strong[Box 42] (converted at the official exchange rate in #strong[Box 23] plus CIF additions in the #strong[Valuation Note] tab) forms the dutiable CIF value in #strong[Box 46]. Under Methods `"2"`--`"6"`, the value in Box 42 / Box 46 or the #strong[Valuation Note] adjustment reflects the substitute or benchmark customs value.], [#strong[Automated Calculation]: ASYCUDA World computes Box 46 from Box 42, Box 23, Box 45, and the #strong[Valuation Note] tab.],
    [#strong[CVDS Tab (Customs Valuation Database System)]], [During SAD selectivity and valuation review, ASYCUDA World compares the declared unit price of the item (#strong[Box 33] HS code, #strong[Box 34] Origin, #strong[Box 38] Net Mass / #strong[Box 41] Supplementary Units) against the #strong[CVDS] database. If the declared Transaction Value (`"1"`) is rejected after consultation and adjusted to a CVDS reference value, the valuation record reflects the fallback/substitute valuation basis (`"2"`, `"3"`, or `"6"`).], [#strong[Selectivity & CVDS Integration]: Controls valuation risk routing and officer price adjustment workflows.],
    [#strong[Valuation Note Tab (General & Item)]], [Statutory additions under Article 21 of the Law on Customs (international freight, marine/air insurance, loading/handling charges, assists, royalties, and packing costs not included in the invoice price) must be declared in the #strong[Valuation Note] tab whenever Method `"1"` is used with an non-CIF Incoterm (such as `FOB` or `EXW` in #strong[Box 20]).], [#strong[Mandatory CIF Completeness]: Omitting freight and insurance additions under `FOB`/`EXW` violates Method `"1"` rules under Prakas No. 387 MEF.BK.],
    [#strong[Box 1 --- Declaration (`type-of-declaration`)]], [Populated (`"1"`--`"6"`) for import declarations (`IM`); normally blank (`""`) for outright export declarations (`EX`).], [#strong[Regime Check]: Ensures proper completion by declaration model.],
  )]
  , kind: table
  )

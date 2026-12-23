#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([\#], [Common Error], [Why It Happens], [System / Audit Impact], [Correct Practice],),
    table.hline(),
    [#strong[1]], [#strong[Declaring Method `"1"` for Free-of-Charge Goods, Samples, or Leased Equipment]], [Declarant enters `"1"` by habit even when the invoice states `"No Commercial Value - Value for Customs Purposes Only"` or when equipment is imported under a lease agreement (`Box 24` code `6x` or `9x`).], [Violates Article 21 of the Law on Customs (which requires an actual sale for export); triggers customs query and revaluation under Method `"2"`, `"3"`, or `"6"`.], [When no sale for export exists, declare the appropriate alternative valuation method (`"2"`, `"3"`, or `"6"` Fallback Method) supported by reference price evidence.],
    [#strong[2]], [#strong[Declaring Method `"1"` Without Including Statutory Additions (Assists, Royalties, Freight)]], [Importer supplies free molds/fabrics (assists) to the foreign factory or pays trademark royalties, but declares only the bare factory invoice price under Method `"1"`.], [Post-Clearance Audit (PCA) reassessment of underpaid duties and taxes plus statutory penalties under the Law on Customs.], [Under Method `"1"`, always declare all statutory additions (freight, insurance, assists, royalties, commissions) in the #strong[Valuation Note] tab.],
    [#strong[3]], [#strong[Skipping Sequential Order Without Justification]], [Jumping directly to Method `"6"` without considering whether Identical (`"2"`) or Similar (`"3"`) goods transaction values exist.], [Non-compliance with the sequential hierarchy in Prakas No. 387 MEF.BK.], [Apply valuation methods `"1"` through `"6"` in strict sequential order in accordance with GDCE valuation guidelines.],
    [#strong[4]], [#strong[Entering Non-Existent Codes (`"0"`, `"7"`, or Text Strings)]], [Typing `"CIF"` or `"0"` into `Valuation Method Code`.], [Immediate ASYCUDA World validation error (`Invalid Valuation Method Code`).], [Only use single-digit codes `"1"` through `"6"` from the dropdown list (or `""` for exports).],
    [#strong[5]], [#strong[Unexplained Related-Party Pricing Under Method `"1"`]], [A Cambodian subsidiary imports from its foreign parent company at transfer prices significantly below arm's-length market levels while claiming Method `"1"`.], [Triggers CVDS / PCA audit and potential rejection of Transaction Value under Article 21(2).], [Maintain transfer pricing / test value documentation proving that the relationship did not influence the price, or consult GDCE for an Advance Ruling on Valuation.],
  )]
  , kind: table
  )

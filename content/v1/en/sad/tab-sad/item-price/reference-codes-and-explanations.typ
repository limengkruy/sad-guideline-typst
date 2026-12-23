Box 42 (#strong[42 - Item Price]) is a quantitative monetary field and does not use reference lookup codes. However, its mathematical interaction with the #strong[Valuation Note (`tab-valuation-note`)] and Box 46 (#strong[46 - Statistical / Customs Value]) follows standard formulas:

=== Mathematical Relationship Between Box 42, the Valuation Note, and Box 46
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Incoterms Group (Box 20)], [Meaning of Box 42 (`Item Commercial Price`)], [Valuation Note Adjustments (`tab-valuation-note`)], [Resulting Customs Value in Box 46 (`KHR`)],),
    table.hline(),
    [#strong[`CIF` / `CIP` / `DAP` / `DDP`]], [Includes cost of goods, international freight, and insurance to the Cambodian port/place of entry.], [Add any unincluded dutiable assists/royalties; deduct post-importation inland transport if separately identified.], [$upright("Box 46") =\(upright("Box 42") times upright("Box 23")\)+ upright("Adjustments (KHR)")$],
    [#strong[`FOB` / `FCA` / `FAS`]], [Cost of goods loaded at the foreign port of export (excludes international ocean/air freight and insurance).], [#strong[Must add] apportioned international Freight and Insurance to the Cambodian frontier.], [$upright("Box 46") =\(upright("Box 42") times upright("Box 23")\)+ upright("Apportioned Freight (KHR)") + upright("Apportioned Insurance (KHR)")$],
    [#strong[`EXW`]], [Ex-Works factory price (excludes foreign inland pickup, export loading, international freight, and insurance).], [#strong[Must add] foreign inland transport/loading, international Freight, and Insurance.], [$upright("Box 46") =\(upright("Box 42") times upright("Box 23")\)+ upright("Foreign Inland/Freight/Insurance (KHR)")$],
    [#strong[Exports (`EX 1` under `FOB`)]], [`FOB` export invoice value of the item in foreign currency.], [Converted directly at Box 23 exchange rate.], [$upright("Box 46") = upright("Box 42") times upright("Box 23")$],
  )]
  , kind: table
  )

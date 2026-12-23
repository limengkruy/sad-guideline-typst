#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Country of Origin Code (34a)]], [#strong[Mandatory]], [Required for #strong[every item] on all import (`IM`), export (`EX`), and transit (`TR`) declarations in ASYCUDA World.],
    [#strong[Origin Region Code]], [#strong[Optional / Conditional]], [Left blank `""` on standard import, export, and transit declarations unless a specific regional origin tracking measure is enacted by GDCE.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[Import Declarations (`IM 4`, `IM 5`, `IM 6`, `IM 7`, `IM 8`):]
  - Enter the 2-letter ISO 3166-1 alpha-2 code of the country where the goods originate in #strong[Country of Origin Code (34a)] (e.g., `CN`, `TH`, `VN`, `KR`, `JP`, `DE`, `US`), verified against the Certificate of Origin (`C/O`), commercial invoice, manufacturer's declaration, and physical origin markings on the goods.
  - Note that `M` (`Multiple`) is #strong[never] permitted in Box 34a at the item level; if a single commercial invoice line contains identical goods of two different countries of origin, they must be split into separate item lines on the SAD.
+ #strong[Export Declarations (`EX 1`, `EX 2`, `EX 3`):]
  - For goods wholly obtained or substantially transformed in Cambodia, enter `KH` in #strong[Country of Origin Code (34a)].
  - For re-exported foreign goods (`EX 3`) that have not undergone substantial transformation in Cambodia, enter the original foreign country of origin code (e.g., `CN`, `JP`, `SG`).
+ #strong[Re-importation of Cambodian Goods (`IM 6`):]
  - When goods previously exported from Cambodia are returned unaltered, enter `KH` (or the original country of manufacture) in #strong[Country of Origin Code (34a)] consistent with the prior export SAD.

#strong[Country of Origin Name] in Box #strong[16 - Country of Origin] is a mandatory header-level field across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) declarations, and is populated automatically by the ASYCUDA World system.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Country of Origin Name]], [Mandatory (M)], [Auto-populated / Read-only], [Automatically populated by ASYCUDA World based on the 2-letter ISO country code(s) selected in #strong[34 - Country of Origin Code] (`Box 34a`). Displays the single country name when all declared items share one origin, or `"VARIOUS"` when items have multiple different origins.],
  )]
  , kind: table
  )

Declarants do not manually type the country name into #strong[Country of Origin Name] in the electronic SAD interface. Instead, users select the applicable 2-letter ISO country code in #strong[34 - Country of Origin Code] for each commodity item (`1` through #strong[5 - Items]), and the system automatically resolves and displays the corresponding header value in Box 16.

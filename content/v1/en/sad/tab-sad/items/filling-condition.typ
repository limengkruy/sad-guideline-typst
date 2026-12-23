#strong[Total Number of Items] in Box #strong[5 - Items] is mandatory for every Single Administrative Document (SAD) across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) procedures, and is automatically calculated by the ASYCUDA World system.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Total Number of Items]], [Mandatory (M)], [Calculated / Read-only], [Automatically calculated by the system for all declarations based on the total number of commodity item segments (`32 - Item No.`) entered in the SAD. Must be at least `1`.],
  )]
  , kind: table
  )

In the ASYCUDA World interface, users do not type a number directly into #strong[Total Number of Items]. The system initializes the field to `1` when a new declaration is created and automatically increments or decrements the count whenever the declarant adds or deletes an item segment. In authorized manual/paper fallback procedures, the declarant must manually enter the exact total number of commodity items declared across the primary SAD form and all continuation sheets.

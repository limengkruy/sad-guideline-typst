Both fields in #strong[3 - Forms] are mandatory components of every registered Single Administrative Document (SAD) across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) customs procedures, and both are populated automatically by the ASYCUDA World system.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Current Form Page (Sub-box 1)]], [Mandatory (M)], [Calculated / Read-only], [Automatically assigned by the system for every declaration page (`1` for the primary SAD page, and sequential integers `2`, `3`, etc. for each continuation sheet when multiple items are declared).],
    [#strong[Total Form Pages (Sub-box 2)]], [Mandatory (M)], [Calculated / Read-only], [Automatically calculated by the system based on the total number of goods items entered in #strong[5 - Items] (`Total Number of Items`).],
  )]
  , kind: table
  )

Declarants and customs brokers do not manually type values into #strong[Current Form Page (Sub-box 1)] or #strong[Total Form Pages (Sub-box 2)] during standard electronic declaration preparation in ASYCUDA World. As commodity item segments (`32 - Item No.`) are added to or removed from the declaration, the system dynamically updates the total page count. Under manual fallback or paper-based contingency procedures authorized by GDCE, both sub-boxes must be completed manually whenever the declaration is not accompanied by a commercial loading list in #strong[4 - Loading Lists].

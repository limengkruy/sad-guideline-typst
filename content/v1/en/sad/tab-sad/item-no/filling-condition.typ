The completion behavior of #strong[Item Number] in Box `32 - Item Number` is automatic and mandatory for every commodity item declared on a Single Administrative Document.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Item Number]], [Mandatory (M)], [Auto-populated / Read-only], [Automatically assigned by ASYCUDA World as a sequential positive integer (`1, 2, 3...`) for every commodity line across all import (`IM`), export (`EX`), and transit (`IM 8` / `TT`) declarations.],
  )]
  , kind: table
  )

Declarants cannot leave #strong[Item Number] blank or edit its number manually on the SAD interface; the system manages the sequence automatically whenever item lines are added or removed.

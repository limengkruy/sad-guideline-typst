The completion behavior of #strong[Official Customs Exchange Rate] in Box `23 - Customs Exchange Rate` is determined automatically whenever an invoice currency code is selected in `Box 22`.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Official Customs Exchange Rate]], [Mandatory (M) (when `Box 22` is completed)], [Auto-populated / Read-only], [Automatically populated by ASYCUDA World from the official GDCE exchange rate table whenever a valid ISO 3-letter currency code is selected in `Box 22 - Currency and Total Invoice Amount`. Displays `1` when `Box 22` currency is `KHR`.],
  )]
  , kind: table
  )

Declarants cannot manually overwrite #strong[Official Customs Exchange Rate]. The rate displayed during draft preparation reflects the active rate on the current system date, and is locked to the official rate in force on the date of customs registration (`Register Date` in `Box A`).

The completion condition for #strong[Location of Goods Code] in Box `30 - Location of Goods` applies across import, export, warehousing, and transit declarations where goods are held at a designated customs-controlled facility.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Location of Goods Code]], [Mandatory (M) / Conditional (C)], [Dropdown selection / Autocomplete], [Mandatory for standard commercial import (`IM 4`), warehousing (`IM 7`), temporary admission (`IM 5`), and export (`EX 1`, `EX 2`, `EX 3`) declarations where cargo is stored at a port terminal, airport cargo shed, dry port, SEZ, or customs examination yard under the jurisdiction of `Box A`. Must be selected from the active facility reference list linked to the customs office in `Box A`.],
  )]
  , kind: table
  )

When a declaration is pre-lodged prior to cargo arrival (`Pre-lodged Flag` checked in `Box A`), #strong[Location of Goods Code] must identify the designated terminal, dry port, or discharge shed where the cargo is scheduled to be unloaded and presented for customs control upon arrival.

#strong[Total Number of Packages] in Box #strong[6 - Total Packages] is mandatory for all customs declarations involving packaged goods across import (`IM`), export (`EX`), and transit (`TT`/`TR`) procedures.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Total Number of Packages]], [Mandatory (M)], [Manual entry], [Required for all SAD declarations. Must equal the sum of package counts declared across all item segments in #strong[31 - Packages and Description of Goods] and match the transport document (`B/L`, `AWB`, or Cargo Manifest). For unpackaged bulk cargo (such as liquid fuel, bulk grain, or loose ore), follow the specific GDCE bulk-cargo package convention (`0` or `1` matching the manifest).],
  )]
  , kind: table
  )

Even when a consignment consists of multiple commodity items packed together inside shared cartons or pallets, #strong[Total Number of Packages] must reflect the actual physical number of outer shipping packages rather than double-counting shared boxes. In such cases, the item-level package counts in #strong[31 - Packages and Description of Goods] are allocated so that their sum equals #strong[Total Number of Packages].

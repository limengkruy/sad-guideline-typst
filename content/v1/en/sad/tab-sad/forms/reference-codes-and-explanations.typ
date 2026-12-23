#strong[3 - Forms] does not use external customs reference code lists, tariff classifications, or ISO code tables. Both #strong[Current Form Page (Sub-box 1)] and #strong[Total Form Pages (Sub-box 2)] are purely numeric counters representing page sequence and total page count (`1`, `2`, `3`, etc.).

For quick reference on how the standard SAD form pagination relates to the number of declared items in #strong[5 - Items]:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Declared Commodity Items (`5 - Items`)], [Primary SAD Page], [Continuation Sheets], [#strong[Total Form Pages (Sub-box 2)]],),
    table.hline(),
    [1 item], [1], [0], [`1`],
    [2 to 4 items], [1], [1], [`2`],
    [5 to 7 items], [1], [2], [`3`],
    [8 to 10 items], [1], [3], [`4`],
  )]
  , kind: table
  )

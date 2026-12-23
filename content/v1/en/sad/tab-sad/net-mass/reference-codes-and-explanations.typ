== Standard Weight Definitions and Unit Conversions (`Net Mass (kg)`)
#strong[Box 38] does not use a lookup code; it requires a numeric measurement in #strong[kilograms (`kg`)]. However, declarants must apply the international WCO / UNECE weight definitions and conversion factors below:

=== 1. WCO Weight Definitions
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Weight Concept], [SAD Box], [Definition],),
    table.hline(),
    [#strong[Container Tare Weight]], [#emph[Excluded from SAD Boxes 35 & 38]], [Empty weight of the reusable intermodal shipping container (`20ft` $approx 2\,200 upright(" kg")$, `40ft` $approx 3\,750 upright(" kg")$). Never include in Box 35 or Box 38.],
    [#strong[Gross Mass (`G.W.`)]], [#strong[Box 35 (`Gross Mass (kg)`)]], [Weight of the goods #strong[plus] all immediate wrappings, cartons, crates, drums, bags, and pallets used for packing and shipping the item.],
    [#strong[Packaging Tare Weight]], [#emph[Difference (`Box 35 - Box 38`)]], [Combined weight of cartons, wooden pallets, bottles, cans, drums, foam, and wrapping film.],
    [#strong[Net Mass (`N.W.`)]], [#strong[Box 38 (`Net Mass (kg)`)]], [Pure weight of the goods themselves #strong[excluding] all outer and immediate packing materials.],
  )]
  , kind: table
  )

#divider()

=== 2. Standard Unit Conversion Table to Kilograms (`kg`)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Source Unit on Invoice / Packing List], [Conversion Formula to `kg`], [Example Source Value], [Correct Entry in Box 38 (`Net Mass (kg)`)],),
    table.hline(),
    [#strong[Kilograms (`kg` / `KGM`)]], [$times 1$], [`18,450.50 kg`], [`18450.5`],
    [#strong[Metric Tons (`MT` / `T` / `TNE`)]], [$times 1\,000$], [`42.75 MT`], [`42750`],
    [#strong[Grams (`g` / `GRM`)]], [$div 1\,000$], [`850 g`], [`0.85`],
    [#strong[Pounds (`lb` / `lbs` / `LBR`)]], [$times 0.45359237$], [`10,000 lbs`], [`4535.924`],
    [#strong[Ounces (`oz` / `ONZ`)]], [$times 0.0283495$], [`100 oz`], [`2.835`],
  )]
  , kind: table
  )

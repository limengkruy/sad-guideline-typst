Box 35 (#strong[35 - Gross Mass (kg)]) is a quantitative measurement field and does not use reference lookup codes. However, standard unit conversion factors and weight definitions apply:

=== 1. Weight Definitions in Customs Declarations
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Weight Term], [Definition], [SAD Box Reference],),
    table.hline(),
    [#strong[Gross Mass (kg)]], [Weight of the goods #strong[plus] all immediate packaging (bottles, cans, retail boxes) and outer shipping packing (cartons, wooden crates, pallets), #strong[excluding] the tare weight of the transport container or vehicle.], [#strong[Box 35] (#strong[Gross Mass (kg)])],
    [#strong[Net Mass (kg)]], [Pure physical weight of the goods themselves, #strong[excluding] all immediate and outer packaging materials.], [#strong[Box 38] (#strong[Net Mass (kg)])],
    [#strong[Container Tare Weight]], [Empty weight of the intermodal ISO shipping container itself (excluded from Box 35 and Box 38).], [Excluded from SAD item weights],
    [#strong[Verified Gross Mass (VGM)]], [Combined weight of the cargo, all packing/dunnage, #strong[plus] the empty container tare weight (`Gross Mass + Container Tare`).], [Used in maritime SOLAS safety; do #strong[not] enter VGM directly in Box 35 unless container tare has been deducted.],
  )]
  , kind: table
  )

#divider()

=== 2. Standard Conversion Factors to Kilograms (`kg`)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Source Unit on Commercial Document], [Symbol], [Multiplication Factor to Convert to `kg`], [Example],),
    table.hline(),
    [#strong[Metric Ton (Tonne)]], [`MT` / `T` / `t`], [$times 1\,000$], [`24.5 MT` $arrow.r$ `24500.0` kg],
    [#strong[Gram]], [`g` / `GM`], [$div 1\,000$ ($times 0.001$)], [`750 g` $arrow.r$ `0.75` kg],
    [#strong[Pound (Avoirdupois)]], [`lb` / `lbs`], [$times 0.45359237$], [`1,000 lbs` $arrow.r$ `453.592` kg],
    [#strong[Short Ton (US)]], [`st`], [$times 907.18474$], [`10 st` $arrow.r$ `9071.847` kg],
  )]
  , kind: table
  )

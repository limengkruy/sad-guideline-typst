#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([\#], [Common Error], [Why It Happens], [System / Audit Impact], [Correct Practice],),
    table.hline(),
    [#strong[1]], [#strong[Swapping Gross Mass (Box 35) and Net Mass (Box 38)]], [Declarant enters the larger gross weight in Box 38 and the smaller net weight in Box 35.], [Immediate ASYCUDA World hard error (`Net mass cannot exceed gross mass`).], [Always enter `G.W.` in #strong[Box 35 (`Gross Mass (kg)`)] and `N.W.` in #strong[Box 38 (`Net Mass (kg)`)].],
    [#strong[2]], [#strong[Entering Metric Tons (`MT`) Instead of Kilograms (`kg`)]], [Entering `25` in `Net Mass (kg)` for a 25-metric-ton shipment of steel coils (`USD 18,000`).], [Distorts the apparent unit value to `USD 720/kg` instead of `USD 0.72/kg`, causing immediate valuation selectivity and manifest/quota write-off discrepancies.], [Always convert metric tons to kilograms by multiplying by `1,000` (`25 MT` = `25000` kg).],
    [#strong[3]], [#strong[Copying Gross Mass Directly Into Net Mass for Packaged Goods]], [Setting `Box 38 = Box 35` out of convenience when the goods are packed on heavy wooden pallets or in crates/drums.], [Triggers a customs examination query or CVDS unit-price distortion (since inflating net weight lowers the calculated `USD/kg` price).], [Obtain the accurate net weight from the Packing List and ensure `Box 38 < Box 35` for packaged goods.],
    [#strong[4]], [#strong[Entering Total Shipment Net Weight on Every Item Line of a Multi-Item SAD]], [On a 4-item SAD with a total net weight of `10,000 kg`, the declarant enters `10000` in Box 38 on all 4 item lines (summing to `40,000 kg`).], [Sum of Box 38 across items exceeds the B/L manifest gross weight, blocking registration or triggering Red Channel inspection.], [Allocate the exact itemized net weight to each corresponding item line so the sum of Box 38 across all items equals the Packing List total net weight.],
    [#strong[5]], [#strong[Rounding Sub-Kilogram Shipments to `0`]], [Express air courier shipment of electronic components weighing `350 grams` is rounded down to `0`.], [System rejects `0` as invalid in `Net Mass (kg)`.], [Enter the exact decimal value in kilograms (`0.35`).],
  )]
  , kind: table
  )

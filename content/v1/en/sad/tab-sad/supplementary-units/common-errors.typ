#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering the number of outer cartons (Box 31) instead of the number of individual units in Supplementary Unit Quantity]], [An importer imports `50 Cartons` containing `10 Laptops` each (`500 Units` total), but enters `50` in #strong[Supplementary Unit Quantity] instead of `500`. This artificially inflates the calculated unit price by $10 times$ and distorts CVDS and trade statistics.], [Always enter the #strong[total count of individual units/pieces] (`500`) in #strong[Supplementary Unit Quantity] when #strong[Supplementary Unit Code] is `U`, while entering `50 Cartons` in Box 31.],
    [#strong[\2. Failing to convert Dozens (`DOZ`) or Packs into individual Units (`U`)]], [Commercial invoice states `1,000 Dozens` of knitted T-shirts (`61091020`), and the declarant enters `1000` in #strong[Supplementary Unit Quantity] instead of `12000` (`1,000 × 12`).], [Always convert commercial billing units (dozens, gross, sets, cases) into the exact statistical unit specified in #strong[Supplementary Unit Code].],
    [#strong[\3. Entering Net Weight (`kg`) instead of Liters (`LTR`) for beverages or petroleum products]], [For beer, wine, or lubricating oil where #strong[Supplementary Unit Code] is `LTR`, the declarant copies the net weight in kilograms from Box 38 into #strong[Supplementary Unit Quantity] without accounting for bottle/can volume or specific gravity.], [Calculate the exact liquid volume in liters (`Number of Cases × Bottles/Cans per Case × Liters per Bottle/Can`) or use the certified density/ullage report for bulk fuels to enter accurate `LTR` in Box 41.],
    [#strong[\4. Mismatch between Box 41 (`U`) and the number of VINs entered in the Vehicles Tab (`tab-vehicles`)]], [Declarant enters `5` in #strong[Supplementary Unit Quantity] for motor vehicles under Heading `8703` or `8711`, but only registers `4` vehicle chassis records in `tab-vehicles`.], [Ensure the integer quantity in #strong[Supplementary Unit Quantity] matches the exact count of vehicle records in `tab-vehicles`.],
  )]
  , kind: table
  )

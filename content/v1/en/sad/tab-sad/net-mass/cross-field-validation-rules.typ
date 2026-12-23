#strong[Box 38 (Net Mass (kg))] interacts directly with physical weight, packaging, valuation, and write-off boxes across the SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 35 --- Gross Mass (kg) (`gross-mass`)]], [For every item line, `Net Mass (kg)` in Box 38 must be less than or equal to `Gross Mass (kg)` in Box 35 (`Box 38 <= Box 35`). For packaged goods (`CT`, `PK`, `PL`, `BG`, `DR` in Box 31), `Box 38` should normally be strictly less than `Box 35` by the tare weight of the packaging; for unpacked bulk cargo (`NE`, `VL`, `VQ`, `VG`, `VR`, `VY` in Box 31), `Box 38 == Box 35`.], [#strong[Hard Error]: ASYCUDA World blocks SAD registration if `Box 38 > Box 35`. Customs officers also flag packaged cargo where `Box 38 == Box 35` if packaging tare weight was omitted.],
    [#strong[Box 31 --- Packages and Description of Goods (`package-type-code`)]], [The ratio between `Net Mass (kg)` (Box 38) and `Number of Packages` (Box 31) must reflect a realistic net weight per package consistent with the commercial description (e.g., 1,000 cartons of 20 kg net each = `20000` kg).], [#strong[Documentary / Physical Check]: Used by customs examination officers at weighbridges and inspection bays to verify sample carton weights.],
    [#strong[Box 41 --- Supplementary Units (`supplementary-quantity`)]], [When the tariff schedule in #strong[Box 33] specifies `KGM` (kilograms) as the statistical unit, or when goods are traded by weight, the quantity in Box 41 and `Net Mass (kg)` in Box 38 must be consistent. Even when Box 41 is in pieces (`U`) or liters (`LTR`), Box 38 must still show a realistic weight per unit.], [#strong[Risk Selectivity Check]: Implausible weight-to-unit ratios (e.g., 500 refrigerators with a declared net mass of `50` kg instead of `25000` kg) trigger a valuation/physical inspection hit.],
    [#strong[Box 42 / Box 46 & CVDS Tab --- Valuation Per Kilogram]], [For commodities valued or benchmarked by weight (`USD/kg` or `USD/MT`, such as steel, plastics, textiles, chemicals, and agricultural goods), `Net Mass (kg)` in Box 38 is the denominator used to verify unit price compliance against the #strong[CVDS] database.], [#strong[Valuation Control]: Understating or overstating `Net Mass (kg)` distorts the unit value per kg and triggers CVDS intervention.],
    [#strong[Box 44 / Attached Document & Write Off Tab]], [When an import license, QIP Master List, or previous declaration (#strong[Box 40]) is tracked and written off in kilograms (`KGM`) or metric tons (`MT`), the `Net Mass (kg)` in Box 38 must match the write-off quantity.], [#strong[Automated Quota Check]: Discrepancies cause CNSW Master List or suspense regime write-off rejection.],
    [#strong[Box 47 --- Calculation of Taxes]], [For tariff lines subject to a specific duty or excise rate per kilogram, `Net Mass (kg)` in Box 38 serves directly as the tax base (`Tax Base`) in Box 47.], [#strong[Automated Tax Engine]: Directly controls specific duty assessment.],
  )]
  , kind: table
  )

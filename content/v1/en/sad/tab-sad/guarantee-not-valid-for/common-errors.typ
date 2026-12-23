#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Leaving Box 52 blank on a Customs Transit Declaration (`IM 8` / `TR 8`)]], [Declarant completes a transit SAD (`CPC 8000`) with Principal (Box 50) and Office of Destination (Box 53), but leaves #strong[Transit Guarantee Type Code] blank `""`. ASYCUDA World blocks registration.], [Always select the applicable #strong[Transit Guarantee Type Code] (or registered transit bond code) in Box 52 on every `IM 8` / `TR 8` declaration.],
    [#strong[2.Insufficient Revolving Guarantee Balance Due to Unacquitted Prior Transit SADs]], [A carrier/dry port operator's Comprehensive Guarantee (`1` / `CG`) in Box 52 has reached its maximum ceiling because previous transit SADs have arrived at destination but have not yet been formally discharged in Box D (`control-by-office-of-destination`).], [Ensure prompt electronic acquittal/discharge of completed transit declarations in Box D at the Office of Destination so that the encumbered #strong[Guarantee Amount (KHR)] in Box B is released back to the revolving guarantee balance.],
    [#strong[\3. Confusing Box 52 (Transit Guarantee) with Box 48 (Prepayment / Deferred Duty Account)]], [Declarant enters a transit bond code in Box 48 on an `IM 8` declaration, or enters a prepayment account code in Box 52 on an `IM 4` declaration.], [Use Box 52 strictly for #strong[Transit Guarantees] on `IM 8` / `TR 8` declarations, and use Box 48 strictly for #strong[Prepayment / Deferred Payment] of payable duties on `IM 4` / `EX 1` declarations.],
    [#strong[\4. Unauthorized use of another Principal's Comprehensive Guarantee code]], [Declarant enters a Comprehensive Guarantee reference in Box 52 that is registered to a different Principal than the one declared in Box 50.], [Ensure the guarantee selected in #strong[Transit Guarantee Type Code] is legally registered to the Principal identified in Box 50.],
  )]
  , kind: table
  )

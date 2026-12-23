#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([\#], [Common Error], [Why It Happens], [System / Audit Impact], [Correct Practice],),
    table.hline(),
    [#strong[1]], [#strong[Populating Box 50 on a Direct Import (`IM 4` / `4000`) or Outright Export (`EX 1` / `1000`) Declaration]], [Declarant mistakenly duplicates Box 14 (Declarant/Broker) details into Box 50 on a non-transit declaration.], [ASYCUDA World validation error or rejection (`Box 50 is reserved for Customs Transit declarations`).], [Leave all 5 sub-fields of #strong[Box 50] completely blank (`""`) for non-transit declarations (`IM 4`, `IM 5`, `IM 7`, `EX 1`, `EX 3`).],
    [#strong[2]], [#strong[Leaving Box 50 Blank on a Customs Transit (`TR 8` / `IM 8`, CPC `8000`) Declaration]], [Declarant fills out #strong[Box 14] and #strong[Box 54] on a transit SAD but forgets to populate #strong[Box 50 (`Principal (Transit)`)].], [Hard system validation error blocking transit SAD registration.], [Populate all 5 sub-fields of #strong[Box 50] on every transit declaration (`8000`).],
    [#strong[3]], [#strong[Declaring a `Principal Identification Code` ThatDoes Not Match the Guarantee Holder in Box 52]], [Entering the consignee's TIN in Box 50 while referencing the customs broker's transit bank guarantee in #strong[Box 52].], [System rejects the guarantee link because a transit guarantee can only secure transit movements where the guarantee holder is the Principal in Box 50.], [Ensure the `Principal Identification Code` in #strong[Box 50] is the exact entity that owns the registered transit guarantee in #strong[Box 52].],
    [#strong[4]], [#strong[Entering an Unregistered or Unauthorized Representative in `Authorized Representative Name`]], [Listing a truck driver or unaccredited clerk who is not legally authorized to bind the Principal.], [Departure customs officer rejects the transit undertaking during documentary verification.], [Enter the full name of the licensed customs broker representative or legally authorized signatory registered with GDCE.],
    [#strong[5]], [#strong[Failure to Monitor Transit Acquittal at the Office of Destination (Box 53)]], [Cargo arrives physically at the destination ICD/SEZ, but the Principal fails to ensure the transit SAD is acquitted in ASYCUDA World (`Box I`).], [Open transit SAD becomes overdue, freezing the Principal's transit guarantee ceiling and blocking new transit declarations.], [Track every transit SAD until the Office of Destination (`Box 53`) completes electronic transit arrival and seal verification in ASYCUDA World.],
  )]
  , kind: table
  )

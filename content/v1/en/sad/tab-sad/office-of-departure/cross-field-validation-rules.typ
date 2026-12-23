#strong[Box C (Office of Departure)] operates as part of the integrated transit control chain on the SAD (`Boxes 50, 51, 52, 53, Box C, and Box D`) and the #strong[Containers Tab] (`tab-containers`).

== Key Cross-Field Validation Matrix
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related SAD Box / Tab], [Related Field Title], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[Box 1 & Box 37 --- Regime & Procedure]], [`Declaration Type Code` & `Extended Procedure Code (4-digit)`], [Box C is active and populated only when the SAD declares a Customs Transit regime (`IM 8` / `TR 8`, `CPC 8000`). For direct imports (`IM 4 / 4000`) or exports (`EX 1 / 1000`), Box C remains empty (`""`).],
    [#strong[Box A / Box 29 --- Office of Lodgement / Entry]], [`Customs Office Code` / `Office of Entry / Exit Code`], [In a transit operation starting at a Cambodian border checkpoint or seaport (e.g., `KHSHV`, `KHBVT`, `KHPPT`), the Customs Office of Departure endorsing Box C corresponds to the border/port office where the transit movement originates.],
    [#strong[Box 50 --- Principal (Transit)]], [`Principal Identification Code` & `Principal Name & Address`], [Box C cannot be endorsed for transit dispatch unless a valid, authorized Transit Principal is declared in Box 50.],
    [#strong[Box 52 & Box B --- Transit Guarantee]], [`Transit Guarantee Type Code` & `Guarantee Amount (KHR)`], [Before endorsing Box C to release goods for transit, the departure customs officer verifies that the transit security guarantee in Box 52 and Box B covers the suspended duties and taxes.],
    [#strong[Box 51 & Box 53 --- Transit Route & Office of Destination]], [`Intended Transit Offices & Route Countries` & `Destination Customs Office & Country`], [The route and transit time limit endorsed in Box C must align with the designated corridor in Box 51 and the final #strong[Office of Destination] in Box 53.],
    [#strong[Containers Tab (`tab-containers`)]], [Container Numbers & Customs Seals], [Any customs seal numbers (`សៀលគយ`) recorded in #strong[Departure Office Control Endorsement] in Box C must match the seal numbers recorded against the respective containers in `tab-containers`.],
    [#strong[Box D --- Control by Office of Destination]], [`Destination Office Control Results`], [Upon arrival at the destination customs office (Box 53), the destination officer compares the physical seals and arrival timestamp against the #strong[Departure Office Control Endorsement] in Box C before issuing the transit acquittal in Box D.],
  )]
  , kind: table
  )

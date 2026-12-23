In #strong[ASYCUDA World], #strong[Box 53 (Office of Destination and Country)] is validated against the declaration model, customs procedure, departure office, transit principal, transit route, and destination control fields.

== Key Cross-Field Validation Matrix
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related SAD Box / Section], [Related Field Title], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[Box 1 & Box 37 --- Regime & Procedure]], [`Declaration Type Code` & `Extended Procedure Code (4-digit)`], [When `Box 1 = IM 8` / `TR 8` (`CPC 8000`), #strong[Office of Destination Code] and #strong[Country of Destination Office Code] in Box 53 are mandatory. For non-transit regimes (`IM 4`, `EX 1`, `IM 7`), Box 53 must remain blank (`""`).],
    [#strong[Box A / Box C --- Office of Lodgement / Departure]], [`Customs Office Code` & `Departure Office Control Endorsement`], [On a transit declaration, the #strong[Office of Destination Code] in Box 53 #strong[cannot be identical] to the Office of Departure in Box A / Box C (a transit movement must occur between two distinct customs offices).],
    [#strong[Box 50 --- Principal (Transit)]], [`Principal Identification Code`], [If Box 53 is populated, Box 50 (`Principal (Transit)`) must also be populated with a valid transit principal who assumes liability until the goods reach the #strong[Office of Destination Code] in Box 53.],
    [#strong[Box 51 --- Intended Offices of Transit and Country]], [`Intended Transit Offices & Route Countries`], [The transit route and intermediate checkpoints declared in Box 51 must logically connect the Office of Departure (Box A / Box C) to the #strong[Office of Destination Code] in Box 53.],
    [#strong[Box 52 & Box B --- Guarantee]], [`Transit Guarantee Type Code` & `Guarantee Amount (KHR)`], [A transit declaration with an #strong[Office of Destination Code] in Box 53 requires a valid transit guarantee in Box 52 and Box B covering the transit journey to that destination.],
    [#strong[Box D --- Control by Office of Destination]], [`Destination Control Result & Clearance Stamp`], [Only the customs office matching #strong[Office of Destination Code] in Box 53 has system permission in ASYCUDA World to record the final arrival inspection and transit acquittal in Box D (unless an official diversion/amendment is executed by GDCE).],
    [#strong[Box 40 on Subsequent Clearance SAD (`IM 4` / `IM 5`)]], [`Transport Document / Previous Declaration No.`], [When inland transit terminates at an inland ICD or SEZ in Box 53 (e.g., `KHPSEZ`), the subsequent import declaration (`IM 4` or `IM 5`) lodged at `KHPSEZ` must cite the acquitted transit declaration number in Box 40.],
  )]
  , kind: table
  )

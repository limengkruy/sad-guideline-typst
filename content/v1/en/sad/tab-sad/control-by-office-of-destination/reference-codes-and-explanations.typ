== 1. Standard Customs Control & Inspection Result Endorsements (`Destination Control Result & Clearance Stamp`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Control Result Status], [Operational Context], [Meaning and Legal Effect],),
    table.hline(),
    [`"CONFORM - SEALS INTACT - TRANSIT ACQUITTED"`], [#strong[Customs Transit (`8000`) at Office of Destination (Box 53)]], [Vehicle and cargo arrived within `Transit Time Limit` with all GDCE seals/E-Locks unbroken and matching departure serials. Discharges the Transit Principal (#strong[Box 50]) and releases the transit guarantee (#strong[Box 52 / Box B]).],
    [`"PHYSICAL INSPECTION & SCAN CONFORM - RELEASE AUTHORIZED"`], [#strong[Red Lane Import/Export (`IM 4` / `EX 1`)]], [Physical examination and X-ray container scan match the declared HS code, quantity, weight, origin, and description. Authorizes rerouting to Green Lane for tax payment and cargo release.],
    [`"DOCUMENTARY CHECK CONFORM - RELEASE AUTHORIZED"`], [#strong[Yellow Lane Import/Export]], [Documentary verification of invoice, packing list, C/O, and permits in #strong[Box 44] is satisfactory. Authorizes assessment (`A-Number`) and cargo release upon payment.],
    [`"NON-CONFORM - VALUE / HS ADJUSTED PER REPORT"`], [#strong[Discrepancy / Post-Inspection Reassessment]], [Inspection revealed undeclared goods, weight excess, HS misclassification, or undervaluation; SAD is amended and reassessed (with applicable penalty) prior to release.],
  )]
  , kind: table
  )

#divider()

== 2. Types of GDCE Customs Seals Recorded in `Seals Identification Numbers`
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Seal Category], [Typical Serial Prefix / Format], [Operational Usage],),
    table.hline(),
    [#strong[GDCE High-Security Mechanical Bolt Seal]], [`GDCE-SL-...` or `KH-CUSTOMS-...`], [Affixed to container doors at the port/border for customs transit, bonded warehouse transfer, or post-inspection resealing.],
    [#strong[GDCE Electronic GPS Tracking Seal (`E-Lock`)]], [`ELOCK-KH-...`], [Reusable satellite/cellular GPS tracking lock affixed to transit containers/trucks moving along national transit corridors under real-time GDCE monitoring.],
  )]
  , kind: table
  )

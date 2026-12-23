== Step-by-Step Procedure at the Customs Office of Departure
=== Departure Office Control Endorsement
+ #strong[For Declarants / Customs Brokers (During SAD Preparation):]

  - For standard import (`IM 4`), export (`EX 1`), and warehousing (`IM 7`) declarations, leave #strong[Departure Office Control Endorsement] empty (`""`).
  - For transit declarations (`IM 8` / `TR 8`, `CPC 8000`), complete Box 50 (`Principal`), Box 51 (`Intended Offices of Transit`), Box 52 (`Guarantee`), and Box 53 (`Office of Destination and Country`), and leave Box C ready for official endorsement by the departure customs officer (unless local customs office procedures instruct pre-noting the container/seal reference).

+ #strong[For Customs Officers at the Office of Departure (During Transit Dispatch):]

  - Verify that the transit declaration (`IM 8` / `TR 8`) is properly registered and that the transit security guarantee in Box 52 / Box B is valid and sufficient.
  - Inspect the transport vehicle/container (Box 18 / `tab-containers`) and affix the official GDCE customs mechanical seal (`សៀលគយ`) or electronic tracking seal (`e-Seal`).
  - Enter the structured #strong[Departure Office Control Endorsement] in Box C recording:
    - #strong[Customs Seal Number(s) / e-Seal ID:] e.g., `GDCE SEAL NO. KH-2025-88412`
    - #strong[Prescribed Transit Time Limit:] e.g., `TIME LIMIT: 24 HOURS` (or specific deadline date/time)
    - #strong[Approved Route / Escort Status:] e.g., `ROUTE: NATIONAL ROAD NO. 4 (KHSHV -> KHPNH), NO ESCORT`
    - #strong[Dispatch Officer Endorsement & Timestamp:] e.g., `APPROVED FOR TRANSIT DEPARTURE 15/10/2025 14:30`

== Technical Validation Specifications
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Attribute], [Specification],),
    table.hline(),
    [#strong[Field Label (EN)]], [`Departure Office Control Endorsement`],
    [#strong[Field Label (KH)]], [`កំណត់សម្គាល់ការិយាល័យគយចេញដំណើរ`],
    [#strong[Data Type]], [Free-text string (`text`)],
    [#strong[Applicable Regime]], [Customs Transit (`IM 8` / `TR 8`, `CPC 8000`); empty (`""`) for non-transit regimes],
    [#strong[Primary User]], [Authorized Customs Officer at the Customs Office of Departure],
  )]
  , kind: table
  )

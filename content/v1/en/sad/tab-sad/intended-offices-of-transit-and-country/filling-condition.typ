#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Intended Transit Offices & Route Countries]], [#strong[Conditional (Transit Only)]], [#strong[Required] on Customs Transit declarations (`IM 8` / `TR 8`, e.g., `CPC 8000`) when intermediate transit checkpoints or prescribed transit corridors are specified between the Office of Departure (Box C) and the Office of Destination (Box 53). #strong[Left blank (`""`)] on all standard import (`IM 4`), temporary admission (`IM 5`), re-import (`IM 6`), warehousing (`IM 7`), and export (`EX 1`, `EX 2`, `EX 3`) declarations.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[International Through-Transit Across Cambodia (`IM 8` / `TR 8` --- Foreign-to-Foreign Transit):]
  - When goods arrive at a Cambodian seaport or border checkpoint (e.g., Sihanoukville Autonomous Port `KHSHV01`) in transit to a neighboring country (e.g., Vietnam via Bavet `KHBAV01` or Laos via Trapeang Kriel `KHTPK01`), enter the planned transit checkpoints, highway corridor, and country codes (`KH`, `VN`, `TH`, `LA`) in #strong[Intended Transit Offices & Route Countries].
+ #strong[Inland / National Customs Transit (`IM 8` --- Port/Border to Inland Dry Port / SEZ):]
  - When goods move under national transit from a frontier customs office (e.g., `KHSHV01` or `KHBAV01`) to an inland clearance depot (ICD) or Special Economic Zone (SEZ), enter any required intermediate checkpoint or designated highway corridor (e.g., `KHSHV01 -> NR4 / Expressway -> KHPNH02 (KH)`), or leave blank if only Box C (Departure) and Box 53 (Destination) are required.
+ #strong[Non-Transit Declarations (`IM 4`, `IM 5`, `IM 6`, `IM 7`, `EX 1`, `EX 2`, `EX 3`):]
  - Leave #strong[Intended Transit Offices & Route Countries] completely blank `""`.

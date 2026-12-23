== Customs-Reserved Transit Control Field
#strong[Box C (Office of Departure)] is an #strong[official customs control field] applicable to #strong[Customs Transit declarations (`IM 8` / `TR 8`, e.g., `CPC 8000`)]. During initial SAD preparation by the declarant or customs broker, it is left blank (`""`) or populated by the customs officer at the Office of Departure during transit validation and release.

=== Departure Office Control Endorsement
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Declaration Scenario], [Box 1 & Box 37 (`CPC`)], [Actor Responsible], [Filling Status and Condition],),
    table.hline(),
    [#strong[National or International Customs Transit (`IM 8` / `TR 8`)]], [`IM 8` / `TR 8` (`CPC 8000`)], [#strong[Customs Officer at Office of Departure] (Initial declarant input: `""` or pre-filled seal/route note if instructed)], [#strong[Mandatory at Transit Dispatch:] Completed by the customs officer at the departure office upon verifying the transit guarantee, affixing customs seals (`សៀលគយ` / `e-Seal`), and authorizing departure toward the Office of Destination (Box 53).],
    [#strong[Direct Import for Home Consumption (`IM 4`)]], [`IM 4` (`CPC 4000`, `4071`)], [Declarant / Customs Officer], [#strong[Leave Blank (`""`)] --- Direct imports cleared at the office of entry do not involve a transit movement from an Office of Departure to an Office of Destination.],
    [#strong[Outright Export (`EX 1`) or Temporary Export (`EX 2`)]], [`EX 1` (`CPC 1000`) / `EX 2`], [Declarant / Customs Officer], [#strong[Leave Blank (`""`)] --- Standard export clearances are endorsed in #strong[Box D (`Control by Office of Destination`)] and the Assessment/Release module, not Box C.],
    [#strong[Entry into Customs Bonded Warehouse (`IM 7`) at Port of Entry]], [`IM 7` (`CPC 7100`)], [Declarant / Customs Officer], [#strong[Leave Blank (`""`)] unless the goods are first moved under a transit procedure (`CPC 8000`) from the border to an inland bonded warehouse.],
  )]
  , kind: table
  )

== Key Rule for Declarants
- When preparing a draft SAD in ASYCUDA World, customs brokers and declarants should #strong[leave `Departure Office Control Endorsement` blank (`""`)] on non-transit declarations, and on transit declarations (`IM 8` / `TR 8`) allow the customs officer at the Office of Departure to enter the official seal, time-limit, and dispatch endorsement during physical/documentary release.

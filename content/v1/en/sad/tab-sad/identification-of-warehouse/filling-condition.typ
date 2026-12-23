== Regime-Dependent Completion Rules
#strong[Box 49 (Identification of Warehouse)] is strictly conditional on the #strong[Declaration Model (Box 1)] and the #strong[Customs Procedure Code (Box 37)]. It is #strong[mandatory] for all customs warehousing entries and ex-warehouse clearances, and #strong[must be left blank] for direct clearances that do not involve a customs bonded warehouse.

=== Customs Bonded Warehouse Code
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Declaration Scenario], [Box 1 & Box 37 (`CPC`)], [Filling Status], [Operational Requirement],),
    table.hline(),
    [#strong[Entry into a Customs Bonded Warehouse]], [`IM 7` (`CPC 7100`, `7200`, `7300`)], [#strong[Mandatory]], [Must enter the active GDCE license code of the customs bonded warehouse receiving the goods.],
    [#strong[Clearance for Home Consumption from a Bonded Warehouse]], [`IM 4` (`CPC 4071`, `4072`)], [#strong[Mandatory]], [Must enter the exact #strong[Customs Bonded Warehouse Code] from which the goods are being withdrawn (matching the previous `IM 7` declaration in Box 40).],
    [#strong[Re-Export from a Customs Bonded Warehouse]], [`EX 3` (`CPC 3171`)], [#strong[Mandatory]], [Must enter the bonded warehouse code from which the goods are being re-exported (including duty-free shop sales/transfers).],
    [#strong[Warehouse-to-Warehouse Transfer]], [`IM 7` (`CPC 7171`)], [#strong[Mandatory]], [Enter the receiving warehouse code in Box 49 (and the previous warehouse code in Box 44 `Additional Warehouse Code` / Box 40).],
    [#strong[Direct Import (`IM 4`, `CPC 4000`) or Outright Export (`EX 1`, `CPC 1000`)]], [`IM 4 (4000)` / `EX 1 (1000)`], [#strong[Leave Blank (`""`)]], [Must remain empty when goods are cleared directly from a port/border temporary storage facility without entering a customs bonded warehouse regime.],
  )]
  , kind: table
  )

=== Authorized Warehousing Period (Days)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Declaration Scenario], [Box 1 & Box 37 (`CPC`)], [Filling Status], [Operational Requirement],),
    table.hline(),
    [#strong[Entry into a Customs Bonded Warehouse (`IM 7`)]], [`IM 7` (`CPC 7100`)], [#strong[Mandatory]], [Enter the authorized storage duration in calendar days (e.g., `180`, `365`, or `730` days under Prakas No. 106 MEF).],
    [#strong[Ex-Warehouse Clearance (`CPC 4071` / `3171`)]], [`IM 4 (4071)` / `EX 3 (3171)`], [#strong[Conditional / `0` or Remaining Days]], [Usually `0` (or left unset/defaulted by system) when withdrawing goods from the warehouse into free circulation or re-export.],
    [#strong[Direct Import / Export (`CPC 4000` / `1000`)]], [`IM 4 (4000)` / `EX 1 (1000)`], [#strong[Leave Blank / `0`]], [Not applicable to non-warehousing declarations.],
  )]
  , kind: table
  )

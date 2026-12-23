#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Deviation from the designated transit route declared in Box 51]], [A transit truck deviates from the authorized highway corridor (e.g., leaving National Road No. 4 / Expressway to enter an unauthorized warehouse) without customs authorization or force majeure notification. This constitutes a customs offense under Article 26 of the Law on Customs and triggers e-Seal geofence alerts.], [Strictly follow the designated transit route declared in #strong[Intended Transit Offices & Route Countries]. In case of road closure, breakdown, or accident, immediately notify the nearest customs office before deviating from the route.],
    [#strong[\2. Populating Box 51 on a standard Home Consumption Import (`IM 4`)]], [Declarant enters border checkpoint names in #strong[Intended Transit Offices & Route Countries] on a regular `IM 4` (`CPC 4000`) declaration instead of using Box 29 (#strong[29 - Office of Entry/Exit]).], [Leave Box 51 blank `""` on all non-transit declarations (`IM 4`, `EX 1`, `IM 7`). Use Box 29 to declare the frontier office of entry/exit.],
    [#strong[\3. Route mismatch with Office of Departure (Box C) and Office of Destination (Box 53)]], [Declarant copies an old `KHBAV01` (Bavet) route string into Box 51 on a transit shipment moving from `KHSHV01` (Sihanoukville) to `KHPOP01` (Poipet).], [Ensure the transit checkpoints and highway route entered in Box 51 accurately reflect the corridor between Box C and Box 53.],
  )]
  , kind: table
  )

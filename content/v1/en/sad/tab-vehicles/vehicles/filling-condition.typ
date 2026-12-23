Completion of the #strong[SAD - Vehicles] tab is #strong[strictly mandatory] whenever any item in #strong[Box 33 (Commodity Code)] falls under #strong[HS Chapter 87] (motor vehicles, motorcycles, tractors, trailers) or designated self-propelled machinery headings under #strong[HS Chapter 84]. ASYCUDAWorld will block declaration registration if an HS code requiring vehicle specification is declared without a matching entry in the #strong[Declared Vehicles Master Grid].

#divider()

== Summary Condition Matrix
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element], [Motor Vehicles (`HS 8701`--`8705`)], [Motorcycles (`HS 8711`)], [Trailers (`HS 8716`) & Self-Propelled Machinery (`HS 8427`/`8429`)],),
    table.hline(),
    [#strong[Header Identification Fields (18 fields: Office, Regime, Registration, Assessment, Declarant)]], [#strong[System-Populated] (Read-Only)], [#strong[System-Populated] (Read-Only)], [#strong[System-Populated] (Read-Only)],
    [#strong[Item Number]], [#strong[Mandatory] (Must match Box 32)], [#strong[Mandatory] (Must match Box 32)], [#strong[Mandatory] (Must match Box 32)],
    [#strong[Vehicle Category / Type]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Mandatory]],
    [#strong[Vehicle Brand / Make & Vehicle Model]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Mandatory]],
    [#strong[Manufacturing / Model Year]], [#strong[Mandatory] (`YYYY`)], [#strong[Mandatory] (`YYYY`)], [#strong[Mandatory] (`YYYY`)],
    [#strong[Vehicle Condition]], [#strong[Mandatory] (`NEW` or `USED`)], [#strong[Mandatory] (`NEW` or `USED`)], [#strong[Mandatory] (`NEW` or `USED`)],
    [#strong[Steering Wheel Position]], [#strong[Mandatory] (`LHD`)], [#strong[Mandatory] (`CENTER` / `LHD` default)], [#strong[Mandatory] (`LHD` / `N/A` for trailers)],
    [#strong[Engine Power / Cylinder Capacity & Engine Power Unit Code]], [#strong[Mandatory] (`CC` for ICE/Hybrid; `KW`/`HP` for pure EV)], [#strong[Mandatory] (`CC` or `KW`)], [#strong[Conditional] --- Mandatory for powered machinery; `0` for non-powered trailers],
    [#strong[Gross Vehicle Weight Rating (GVWR in kg)]], [#strong[Mandatory] (Crucial for HS 8704 trucks)], [#strong[Mandatory]], [#strong[Mandatory]],
    [#strong[Chassis Number / VIN (17-character)]], [#strong[Mandatory] (Unique 17-char ISO VIN)], [#strong[Mandatory] (Frame/VIN number)], [#strong[Mandatory] (Chassis/Serial number)],
    [#strong[Engine Serial Number]], [#strong[Mandatory] (Engine block or EV motor serial)], [#strong[Mandatory]], [#strong[Conditional] --- Mandatory if powered (`N/A` for non-powered trailers)],
    [#strong[Vehicle Exterior Color]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Mandatory]],
    [#strong[Fuel / Propulsion Type]], [#strong[Mandatory] (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV`, `EV`)], [#strong[Mandatory] (`GASOLINE`, `EV`)], [#strong[Conditional] (`DIESEL`, `EV`, or `NONE` for trailers)],
    [#strong[Maximum Speed (km/h)]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Optional / Conditional]],
    [#strong[Vehicle Technical Specifications]], [#strong[Mandatory] (Seat count, drivetrain, trim, battery kWh)], [#strong[Optional / Recommended]], [#strong[Recommended] (Payload capacity, axle count)],
    [#strong[Declared Vehicles Master Grid]], [#strong[Mandatory] (1 row per physical unit)], [#strong[Mandatory] (1 row per physical unit)], [#strong[Mandatory] (1 row per physical unit)],
  )]
  , kind: table
  )

#divider()

== Detailed Condition Rules
=== 1. One Row Per Physical Vehicle Unit (Matching Box 41 Supplementary Units)
- Every physical vehicle or motorcycle imported or exported must have its own individual row in the #strong[Declared Vehicles Master Grid] with a unique #strong[Chassis Number / VIN (17-character)] and #strong[Engine Serial Number].
- If #strong[Box 41 (Supplementary Units)] for Item `1` declares `5 NMB` (five identical commercial trucks), the #strong[Declared Vehicles Master Grid] must contain #strong[5 distinct rows] linked to `Item Number = 1`.

=== 2. Steering Wheel Position (`LHD` vs. `RHD` Prohibition)
- Under Cambodian law (#strong[Sub-Decree No. 370 ANKr.BK] and Royal Government directives on road traffic safety), the importation of #strong[Right-Hand Drive (`RHD`)] passenger cars, SUVs, pickups, and commercial trucks is #strong[strictly prohibited].
- #strong[Steering Wheel Position] must be `LHD` (Left-Hand Drive) unless the vehicle is specialized engineering/firefighting equipment accompanied by an explicit Royal Government / MEF exemption authorization registered in the #strong[Attached Document] tab.

=== 3. Engine Power / Cylinder Capacity & Fuel / Propulsion Type Alignment with HS Code (Box 33)
- For internal combustion (`GASOLINE`, `DIESEL`) and hybrid (`HYBRID`, `PHEV`) vehicles under #strong[HS 8703 / 8704 / 8711], #strong[Engine Power Unit Code] must be `CC` and #strong[Engine Power / Cylinder Capacity] must fall within the exact cylinder capacity bracket of the 8-digit AHTN code declared in #strong[Box 33] (for example, `<= 1,500 cc`, `1,501–3,000 cc`, or `> 3,000 cc`).
- For pure Battery Electric Vehicles (`EV` under `HS 8703.80`), #strong[Fuel / Propulsion Type] must be `EV` (or `ELECTRIC`) and #strong[Engine Power Unit Code] must be `KW` (or `HP`).

This guide provides step-by-step instructions for completing the #strong[SAD - Vehicles] tab in ASYCUDAWorld and details the data validation rules for all 35 sub-elements.

#divider()

== Step-by-Step Filling Method
=== Step 1: Complete the SAD Item Segment for the Vehicle (`Boxes 31–47`)
+ On the main SAD Item Segment, enter the 8-digit AHTN commodity code for the vehicle in #strong[Box 33] (e.g., `8703.80.99` for a new Battery Electric SUV, `8703.23.65` for a gasoline SUV `1,500–3,000 cc`, or `8704.22.29` for a diesel commercial truck), the gross/net weight in #strong[Boxes 35 & 38], and the exact unit count (`NMB`) in #strong[Box 41].

=== Step 2: Enter Technical Identification Data on the SAD - Vehicles Tab
+ Open the #strong[Vehicles] tab. Verify that the 18 header fields (#strong[Customs Office Code], #strong[Model of Declaration], #strong[General Regime], #strong[Declarant Code], etc.) are populated from the SAD Header.
+ In #strong[Item Number], enter or select the SAD item number (`1`, `2`, etc.) corresponding to the vehicle item.
+ Select the #strong[Vehicle Category / Type] (e.g., `SUV`, `SEDAN`, `PICKUP`, `TRUCK`, `MOTORCYCLE`), #strong[Vehicle Brand / Make] (e.g., `BYD`, `TOYOTA`, `LEXUS`, `ISUZU`), and enter the exact #strong[Vehicle Model] (e.g., `ATTO 3`, `HILUX REVO`, `RX350`).
+ Enter the 4-digit #strong[Manufacturing / Model Year] (e.g., `2026` or `2023`), select #strong[Vehicle Condition] (`NEW` or `USED`), and select #strong[Steering Wheel Position] (`LHD`).
+ Enter #strong[Engine Power / Cylinder Capacity] and select #strong[Engine Power Unit Code]:
  - For gasoline, diesel, or hybrid vehicles, enter the exact cylinder displacement in cubic centimetres (e.g., `2755`) and select `CC`.
  - For pure electric vehicles (`EV`), enter the rated electric motor output in kilowatts (e.g., `150`) and select `KW`.
+ Enter the #strong[Gross Vehicle Weight Rating (GVWR in kg)] from the manufacturer's specification plate.
+ Carefully type the 17-character #strong[Chassis Number / VIN (17-character)] (verifying every character against the physical chassis stamping, Export Certificate, and Bill of Lading---note that standard ISO 3779 VINs never contain the letters `I`, `O`, or `Q`) and the #strong[Engine Serial Number].
+ Select #strong[Vehicle Exterior Color] and #strong[Fuel / Propulsion Type] (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV`, or `EV`), and enter #strong[Maximum Speed (km/h)].
+ In #strong[Vehicle Technical Specifications], enter seating capacity, drive configuration (`4WD`/`2WD`), trim level, and (for EVs) battery capacity in `kWh` (e.g., `5 SEATS, FWD, 60.48 KWH BLADE BATTERY, EXTENDED RANGE`).
+ Add the vehicle record to the #strong[Declared Vehicles Master Grid]. If the SAD item covers multiple vehicles (`Box 41 > 1`), repeat Steps 2--10 for each individual vehicle until the count of rows for that item in #strong[Declared Vehicles Master Grid] equals #strong[Box 41].

#divider()

== Field-Level Data Validation Table
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Header Identification Fields (18 fields)]], [Text / Number], [Standard SAD Header formats], [Read-only; synchronized with SAD Header (`Boxes A, 1, 5, 7, 14`).],
    [#strong[Item Number]], [Number], [Integer `(1..999)`], [Must correspond to a valid vehicle item line in Box 32/Box 33.],
    [#strong[Vehicle Category / Type]], [Text], [Up to 30 characters], [Must be a valid GDCE vehicle category code/name.],
    [#strong[Vehicle Brand / Make]], [Text], [Up to 35 characters], [Mandatory; valid manufacturer make (`TOYOTA`, `LEXUS`, `BYD`, `FORD`, etc.).],
    [#strong[Vehicle Model]], [Text], [Up to 50 characters], [Mandatory; specific model and series name.],
    [#strong[Manufacturing / Model Year]], [Number], [4-digit year (`YYYY`)], [Must be a valid year `1990 <= Year <= Current Year + 1` and consistent with VIN 10th character.],
    [#strong[Vehicle Condition]], [Text], [`NEW` or `USED`], [Mandatory; must match the HS subheading ("New" vs. "Other/Used") in Box 33 where applicable.],
    [#strong[Steering Wheel Position]], [Text], [`LHD` (or `RHD` / `CENTER`)], [Must be `LHD` for standard road vehicles under Cambodian law.],
    [#strong[Engine Power / Cylinder Capacity]], [Number], [Decimal `(10,2)`], [Must be `> 0` (for powered vehicles) and match the cylinder/power bracket of Box 33.],
    [#strong[Engine Power Unit Code]], [Text], [`CC`, `KW`, or `HP`], [`CC` for ICE/Hybrid; `KW` or `HP` for pure Electric (`EV`).],
    [#strong[Gross Vehicle Weight Rating (GVWR in kg)]], [Number], [Decimal `(12,2)`], [Must be `>= Item Net Mass` per unit and match the GVWR bracket for HS 8704 trucks.],
    [#strong[Chassis Number / VIN (17-character)]], [Text], [17 alphanumeric chars (`[A-HJ-NPR-Z0-9]{17}`) for ISO VIN (or manufacturer chassis format)], [Mandatory; must be unique across the declaration and free of forbidden letters (`I`, `O`, `Q` in ISO VINs).],
    [#strong[Engine Serial Number]], [Text], [Up to 30 alphanumeric chars], [Mandatory for all powered vehicles; stamped serial on engine/motor block.],
    [#strong[Vehicle Exterior Color]], [Text], [Up to 25 characters], [Mandatory; primary body paint color.],
    [#strong[Fuel / Propulsion Type]], [Text], [Up to 20 characters], [Must match propulsion subheading in Box 33 (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV`, `EV`).],
    [#strong[Maximum Speed (km/h)]], [Number], [Integer `(1..400)`], [Manufacturer rated top speed in `km/h`.],
    [#strong[Vehicle Technical Specifications]], [Text], [Up to 250 characters], [Seating count, axles, drivetrain (`4WD`/`2WD`), trim, battery capacity.],
    [#strong[Declared Vehicles Master Grid]], [List / Array], [Structured vehicle records], [Total rows for each Item Number must equal the supplementary unit count (`NMB`) in Box 41.],
  )]
  , kind: table
  )

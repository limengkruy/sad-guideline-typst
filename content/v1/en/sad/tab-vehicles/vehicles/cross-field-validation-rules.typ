ASYCUDAWorld performs strict cross-field validations between the #strong[SAD - Vehicles] tab, the SAD Item Segment (#strong[Boxes 31, 32, 33, 35, 38, 41, 42, 47]), the #strong[Valuation Note], and the #strong[GDCE Vehicle Valuation Reference Schedule].

#divider()

== 1. Cross-Checks with SAD Item Segment Boxes
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[VEH-01]], [#strong[Declared Vehicles Master Grid] Row Count ↔ #strong[Box 41 (Supplementary Units)]], [For any item classified under HS Chapter 87 (or vehicle-tracked HS 84 headings), the number of vehicle rows entered in #strong[Declared Vehicles Master Grid] for that #strong[Item Number] must equal the exact quantity (`NMB`) declared in #strong[Box 41].],
    [#strong[VEH-02]], [#strong[Fuel / Propulsion Type], #strong[Engine Power / Cylinder Capacity], #strong[Engine Power Unit Code] ↔ #strong[Box 33 (HS/AHTN Code)]], [The propulsion type and engine cylinder capacity (`CC`) or electric motor rating (`KW`) must match the 8-digit AHTN subheading in #strong[Box 33]:#linebreak()• Spark-ignition (`GASOLINE`): `8703.21` ($lt.eq 1\,000 upright(" cc")$), `8703.22` ($1\,001 upright("–") 1\,500 upright(" cc")$), `8703.23` ($1\,501 upright("–") 3\,000 upright(" cc")$), `8703.24` ($> 3\,000 upright(" cc")$).#linebreak()• Compression-ignition (`DIESEL`): `8703.31` ($lt.eq 1\,500 upright(" cc")$), `8703.32` ($1\,501 upright("–") 2\,500 upright(" cc")$), `8703.33` ($> 2\,500 upright(" cc")$).#linebreak()• Hybrid (`HYBRID` / `PHEV`): `8703.40`--`8703.70`.#linebreak()• Pure Battery Electric (`EV`): `8703.80`.],
    [#strong[VEH-03]], [#strong[Gross Vehicle Weight Rating (GVWR in kg)] ↔ #strong[Box 33 (`HS 8704`)] & #strong[Box 35 / Box 38]], [For commercial trucks under #strong[HS 8704], #strong[Gross Vehicle Weight Rating (GVWR in kg)] must match the AHTN weight subheading ($lt.eq 5 upright(" tonnes")$, $5 upright("–") 20 upright(" tonnes")$, or $> 20 upright(" tonnes")$) and must be greater than the empty curb weight (`Box 38 Net Mass` per unit).],
    [#strong[VEH-04]], [#strong[Vehicle Technical Specifications] (Seating Capacity) ↔ #strong[Box 33 (`HS 8702` vs. `HS 8703`)]], [Motor vehicles designed for the transport of #strong[10 or more persons (including the driver)] must be classified under #strong[HS 8702] (`BUS / VAN`), whereas passenger vehicles for #strong[fewer than 10 persons] must be classified under #strong[HS 8703].],
  )]
  , kind: table
  )

#divider()

== 2. Valuation, Tax Calculation, and Regulatory Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[VEH-05]], [#strong[Vehicle Brand / Make], #strong[Vehicle Model], #strong[Manufacturing / Model Year], #strong[Engine Power / Cylinder Capacity] ↔ #strong[Box 42 / Valuation Note]], [Customs Valuation Officers cross-check the vehicle's exact Make, Model, Model Year, Trim, and Cylinder Capacity/Power against the official #strong[GDCE Vehicle Valuation Database].],
    [#strong[VEH-06]], [#strong[Chassis Number / VIN (17-character)] Uniqueness ↔ #strong[GDCE & MPWT National Registry]], [Each #strong[Chassis Number / VIN (17-character)] must be unique within the declaration and must not duplicate a VIN already cleared for home use (`IM 4`) in the national customs database.],
    [#strong[VEH-07]], [#strong[Steering Wheel Position] ↔ #strong[Prohibited & Restricted Goods Rules]], [Selecting `RHD` (Right-Hand Drive) for a standard road vehicle triggers a compliance block unless an authorized government exemption code and permit are attached in #strong[Box 37] and #strong[Box 44 / Attached Document].],
  )]
  , kind: table
  )

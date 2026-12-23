== 1. ISO 6346 Container Size & Type Codes (`Container Size & Type Code`)
#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([Code (Commercial / ISO)], [Description], [Nominal Length & Height], [Typical Empty Tare Weight (`Container Tare Weight (kg)`)], [Scanning Fee (`SCF` under Prakas 452)],),
    table.hline(),
    [#strong[`20GP` / `22G1`]], [20-Foot General Purpose Dry Container], [20 ft × 8 ft × 8 ft 6 in], [`2,150 – 2,300 kg`], [`80,000 KHR` / container],
    [#strong[`20RF` / `22R1`]], [20-Foot Refrigerated (Reefer) Container], [20 ft × 8 ft × 8 ft 6 in], [`2,900 – 3,100 kg`], [`80,000 KHR` / container],
    [#strong[`20OT` / `22U1`]], [20-Foot Open Top Container], [20 ft × 8 ft × 8 ft 6 in], [`2,200 – 2,400 kg`], [`80,000 KHR` / container],
    [#strong[`20TK` / `22T1`]], [20-Foot ISO Tank Container (Liquids/Gases)], [20 ft × 8 ft × 8 ft 6 in], [`3,400 – 4,000 kg`], [`80,000 KHR` / container],
    [#strong[`40GP` / `42G1`]], [40-Foot General Purpose Dry Container], [40 ft × 8 ft × 8 ft 6 in], [`3,700 – 3,850 kg`], [`128,000 KHR` / container],
    [#strong[`40HC` / `45G1`]], [40-Foot High Cube Dry Container], [40 ft × 8 ft × 9 ft 6 in], [`3,850 – 4,020 kg`], [`128,000 KHR` / container],
    [#strong[`40RF` / `45R1`]], [40-Foot High Cube Refrigerated (Reefer)], [40 ft × 8 ft × 9 ft 6 in], [`4,400 – 4,800 kg`], [`128,000 KHR` / container],
    [#strong[`40OT` / `42U1`]], [40-Foot Open Top Container], [40 ft × 8 ft × 8 ft 6 in], [`3,850 – 4,100 kg`], [`128,000 KHR` / container],
    [#strong[`40FR` / `42P3`]], [40-Foot Flat Rack Container (Heavy Machinery)], [40 ft × 8 ft × 8 ft 6 in], [`4,800 – 5,300 kg`], [`128,000 KHR` / container],
    [#strong[`45HC` / `L5G1`]], [45-Foot High Cube Dry Container], [45 ft × 8 ft × 9 ft 6 in], [`4,700 – 4,900 kg`], [`128,000 KHR` / container],
  )]
  , kind: table
  )

#divider()

== 2. Container Load Status Codes (`Container Load Indicator (FCL/LCL)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Indicator Code], [Full Name], [Operational Meaning],),
    table.hline(),
    [#strong[`FCL` (or `1/1`)]], [#strong[Full Container Load]], [The entire container carries goods consigned to a single importer/exporter under one Bill of Lading (or multiple items belonging to the same consignee on the same SAD).],
    [#strong[`LCL` (or `1/2`, `1/3`)]], [#strong[Less than Container Load]], [Consolidated container carrying cargo for multiple unrelated importers/exporters under separate House Bills of Lading (`HBL`), unstuffed at a Container Freight Station (`CFS`) or bonded warehouse.],
    [#strong[`EMP` (or `0/0`)]], [#strong[Empty Repositioning Container]], [Empty shipping container imported or exported as transport equipment without commercial cargo inside.],
  )]
  , kind: table
  )

#divider()

== 3. Common UN/ECE Recommendation 21 Package Type Codes (`Package Type Code`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Code], [English Description], [Khmer Description],),
    table.hline(),
    [#strong[`CT`]], [Carton (Corrugated fiberboard box)], [កេសកាតុង],
    [#strong[`PK`]], [Package (Standard wrapped unit)], [កញ្ចប់],
    [#strong[`PL`]], [Pallet (Wooden or plastic skid/pallet)], [ប៉ាឡែត],
    [#strong[`BG`]], [Bag (Woven polypropylene, jute, or paper sack)], [បាវ / ថង់ធំ],
    [#strong[`DR`]], [Drum (Steel or plastic cylindrical drum)], [ធុងដែក / ធុងជ័រ],
    [#strong[`CR`]], [Crate (Wooden frame or crate)], [កេសឈើ],
    [#strong[`RL`]], [Roll / Reel (Fabric roll, paper reel, steel coil)], [ដុំរមូរ],
    [#strong[`BA`]], [Bale (Compressed textile or raw cotton bale)], [ដុំគាប (បាល់)],
    [#strong[`CS`]], [Case], [ប្រអប់ / កេស],
  )]
  , kind: table
  )

#divider()

== 4. ISO 6346 Container Identification Number Structure (`Container Identification Number`)
An 11-character ISO 6346 number such as #strong[`MSKU4589123`] consists of:

+ #strong[Owner Code (`MSK`):] 3 uppercase letters registered with the Bureau International des Containers (BIC).
+ #strong[Equipment Category Identifier (`U`):] `U` = all freight containers; `J` = detachable freight container-related equipment; `Z` = trailers and chassis.
+ #strong[Serial Number (`458912`):] 6 Arabic numerals uniquely identifying the container within the owner's fleet.
+ #strong[Check Digit (`3`):] 1 numeric digit calculated via the ISO 6346 Modulo-11 weighted sum formula to detect transcription typos.

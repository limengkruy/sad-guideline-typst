#strong[21 - Identity and Nationality of Active Means of Transport Crossing the Border] uses standard transport registration formats and ISO 3166-1 alpha-2 country codes for conveyance nationality.

=== Transport Identity Formats by Border Mode (`Identity of Border Transport (Sub-box 1)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Border Transport Mode (Box 25)], [Standard Entry Format in Sub-box 1], [Practical Example],),
    table.hline(),
    [`1` --- Sea Transport], [`VESSEL NAME` + `V.` / `VOYAGE NO.`], [`"SITV QINGDAO V.2508S"`],
    [`8` --- Inland Waterway (River)], [`BARGE / VESSEL NAME` + `VOYAGE NO.`], [`"MEKONG EXPRESS 02 V.2511"`],
    [`4` --- Air Transport], [`IATA AIRLINE CODE` + `FLIGHT NO.`], [`"KE689"`, `"VN920"`, `"CZ8313"`],
    [`3` --- Road Transport], [`TRUCK LICENSE PLATE` (+ `TRAILER PLATE`)], [`"3A-8899 / RM-1045"`, `"51C-45892"`],
    [`2` --- Rail Transport], [`TRAIN / LOCOMOTIVE / WAGON NO.`], [`"TR-KH-TH-104"`],
  )]
  , kind: table
  )

=== Common Conveyance Flag / Registration Nationality Codes (`Nationality of Border Transport (Sub-box 2)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([ISO Code], [Flag State / Registration Country], [Typical Conveyance Context],),
    table.hline(),
    [`PA`], [Panama], [Major international maritime container vessel flag state],
    [`LR`], [Liberia], [Major international maritime container vessel flag state],
    [`MH`], [Marshall Islands], [Major international maritime vessel flag state],
    [`SG`], [Singapore], [Regional container feeder vessels and Singapore Airlines flights],
    [`HK`], [Hong Kong, China], [Regional container vessels and air cargo flights],
    [`CN`], [China], [Chinese-flagged ocean vessels and Chinese airline flights],
    [`VN`], [Vietnam], [Cross-border road trucks (e.g., via Bavet) and Mekong river barges],
    [`TH`], [Thailand], [Cross-border road trucks (e.g., via Poipet) and coastal vessels],
    [`KH`], [Cambodia], [Cambodian-registered cross-border trucks, barges, and national carriers],
    [`KR`], [Republic of Korea], [Korean-flagged vessels and airline flights],
  )]
  , kind: table
  )

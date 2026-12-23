#strong[Location of Goods Code] in Box `30 - Location of Goods` must remain consistent with several related SAD fields:

+ #strong[Jurisdictional Alignment with `Box A - Office Code`:]
  - Every #strong[Location of Goods Code] in ASYCUDA World is registered under a specific parent customs office. Selecting a location code belonging to Phnom Penh (`KHPNH`) when `Box A` is Sihanoukville Autonomous Port (`KHKOS` / `KHSHV`) will fail system reference validation.
+ #strong[Consistency with `Box A - Manifest Reference` (Electronic Cargo Manifest):]
  - When an electronic manifest is linked in `Box A`, the shed or terminal location recorded on the manifest waybill must align with #strong[Location of Goods Code] in Box `30`.
+ #strong[Relationship with `Box 49 - Identification of Warehouse`:]
  - While Box `30` (#strong[Location of Goods Code]) identifies the temporary storage shed, port terminal, dry port, or physical inspection site where the cargo is currently located for clearance, `Box 49` (`Identification of Warehouse`) specifically identifies a licensed customs bonded warehouse (`IM 7` warehousing regime or ex-warehouse clearance). When goods are entered into or cleared from a customs bonded warehouse, Box `30` and `Box 49` must be mutually consistent.

ASYCUDA World validates #strong[29 - Office of Entry/Exit] against the clearance office, transport modes, and manifest records:

+ #strong[Internal Consistency Between `Office of Entry/Exit Code` and `Office of Entry/Exit Name`:] #strong[Office of Entry/Exit Name] must match the official customs office name mapped to #strong[Office of Entry/Exit Code] in the GDCE ASYCUDA World office table.
+ #strong[Compatibility with Box 25 (`25 - Mode of Transport at Border`):] The border office selected in #strong[Office of Entry/Exit Code] must correspond physically to the border transport mode declared in Box 25:
  - Seaport offices (such as `KHKOS` Sihanoukville Autonomous Port) require maritime transport (`1`) or own propulsion (`9`).
  - Airport offices (such as `KHPNHAP` / `KHTIA` or Siem Reap) require air transport (`4`), postal (`5`), or own propulsion (`9`).
  - Land border checkpoints (such as `KHBAV` Bavet or `KHPOI` Poipet) require road (`3`), rail (`2`), fixed installation (`7`), or own propulsion (`9`).
  - River border checkpoints and river ports (such as Kaam Samnar / `KHPNH` Phnom Penh Autonomous Port) require inland waterway (`8`) or waterborne transport (`1`/`8`).
+ #strong[Relationship with Box A (`A - Office of Lodgement / Destination`) and Box 26 (`26 - Inland Mode of Transport`):]
  - When clearance takes place directly at the border office of entry or exit, #strong[Office of Entry/Exit Code] in Box 29 equals the Clearance Office Code in Box A, and Box 26 is ordinarily left blank.
  - When clearance takes place at an inland dry port, Special Economic Zone (`SEZ`), or bonded warehouse in Box A, #strong[Office of Entry/Exit Code] in Box 29 must still identify the external border office (such as `KHKOS` or `KHBAV`) where the goods crossed or will cross the border, and Box 26 specifies the domestic inland transport mode (`3`, `2`, or `8`).
+ #strong[Alignment with Box 27 (`27 - Place of Loading/Discharge`) and Cargo Manifest (`tab-write-off`):] For direct border clearances, #strong[Office of Entry/Exit Code] must match the customs office where the carrier's electronic Cargo Manifest is registered.

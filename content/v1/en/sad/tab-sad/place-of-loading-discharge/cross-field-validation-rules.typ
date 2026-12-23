ASYCUDA World validates Box 27 (#strong[27 - Place of Loading/Discharge]) against transport mode, customs office, and cargo manifest fields across the SAD:

+ #strong[Box 27 vs. Box 25 (`mode-of-transport-at-border` --- 25 - Mode of Transport at the Border):]
  - The declared #strong[Place of Loading/Discharge Code] must be geographically and operationally compatible with the border transport mode in Box 25:
    - If Box 25 is `1` (Sea Transport), Box 27 must represent a maritime port (e.g., `KHKOS` Sihanoukville, `KHOKN` Oknha Mong Port) or an international river port (`KHPNH` Phnom Penh Autonomous Port).
    - If Box 25 is `4` (Air Transport), Box 27 must represent an international airport location (`KHPNH` Phnom Penh / Techo International Airport, `KHREP` Siem Reap-Angkor International Airport, `KHKOS` Sihanoukville International Airport).
    - If Box 25 is `3` (Road Transport), Box 27 must represent a land border checkpoint or inland dry port (e.g., `KHBAV` Bavet, `KHPOP` Poipet, `KHPNH` Phnom Penh Dry Ports).
+ #strong[Box 27 vs. Box 29 (`office-of-entry-exit` --- 29 - Office of Entry/Exit) & Box A (`office-of-lodgement-destination`):]
  - For direct frontier clearance without inland transit, the location in Box 27 must correspond to the jurisdiction of the customs office declared in Box A and Box 29 (e.g., `KHKOS` aligns with Sihanoukville Customs and Excise Branch `KHSHV01`).
+ #strong[Box 27 vs. Cargo Manifest / Bill of Lading:]
  - During electronic manifest write-off in ASYCUDA World, the place of discharge/loading in the manifest header/waybill must match the location declared in Box 27.

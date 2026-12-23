=== Identity of Border Transport (Sub-box 1)
- #strong[Entry Method & Format:] Manually enter the registration identifier of the active means of transport crossing the Cambodian border (`text`, alphanumeric string):
  - #strong[Sea / River Transport:] Enter the vessel or barge name followed by the voyage number as shown on the Bill of Lading and inward/outward manifest (for example, `"SITV QINGDAO V.2508S"` or `"MEKONG STAR V.102"`).
  - #strong[Air Transport:] Enter the airline IATA code and flight number (and date if required) as shown on the Air Waybill (for example, `"KE689"` or `"SQ154"`).
  - #strong[Road Transport:] Enter the license plate / registration number of the truck tractor (and trailer if coupled) crossing the land border checkpoint (for example, `"3A-8899 / RM-1045"` or `"51C-45892"`).
- #strong[Active Propulsion Rule:] For coupled transport (such as a tugboat pushing a barge or a tractor unit pulling a semi-trailer), identify the active propulsion means of transport (and trailer/barge registration where required by border manifest practice).

=== Number of Transport Units / Trucks
- #strong[Entry Method & Format:] Enter a positive integer (`number`, e.g., `1`, `2`, `5`) representing the number of trucks or active transport units carrying the declared consignment across the border. For road freight convoys carrying a single multi-truck consignment across a land border, enter the exact count of trucks; for a single vessel, flight, or single truck, enter `1` (or leave `null` where not applicable to the mode).
- #strong[Validation:] Must be a positive integer (`>= 1`) when populated; negative numbers, zero, or decimals are rejected.

=== Nationality of Border Transport (Sub-box 2)
- #strong[Entry Method & Format:] Select the two-letter ISO 3166-1 alpha-2 country code (`text`, 2 uppercase alphabetic characters) from the dropdown list representing the country in which the active border transport is registered (for example, `PA` for a Panama-flagged vessel, `SG` for a Singapore-flagged vessel, `VN` for a Vietnamese-registered truck/barge, `TH` for a Thai-registered truck, or `KH` for a Cambodian-registered truck/vessel).
- #strong[Validation:] ASYCUDA World validates the code against the ISO 3166-1 alpha-2 country reference table.

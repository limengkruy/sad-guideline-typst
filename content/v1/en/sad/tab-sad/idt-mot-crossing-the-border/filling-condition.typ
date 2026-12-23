Completion of #strong[21 - Identity and Nationality of Active Means of Transport Crossing the Border] is required for import, export, and transit declarations where goods physically cross the external border of Cambodia, with specific exemptions for postal or fixed-installation modes.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Identity of Border Transport (Sub-box 1)]], [Mandatory (M) / Conditional (C)], [Manual entry], [Required for standard import (`IM`), export (`EX`), and transit (`TT`) declarations crossing the border by sea, river, air, road, or rail. Records the vessel name and voyage number, flight number, or truck/trailer registration number(s). May be omitted for postal traffic or fixed installations.],
    [#strong[Number of Transport Units / Trucks]], [Conditional (C)], [Manual entry], [Applicable primarily for road transport consignments crossing land border checkpoints (e.g., Bavet, Poipet) to specify the integer number of trucks/transport units carrying the consignment (or `1` for a single conveyance). Leave `null` or `1` as required by the transport mode.],
    [#strong[Nationality of Border Transport (Sub-box 2)]], [Mandatory (M) / Conditional (C)], [Dropdown selection], [Required whenever #strong[Identity of Border Transport (Sub-box 1)] is populated; specifies the 2-letter ISO country code of registration (flag state) of the active means of transport crossing the border.],
  )]
  , kind: table
  )

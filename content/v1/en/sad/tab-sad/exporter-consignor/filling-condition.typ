The filling conditions for #strong[2 - Exporter/Consignor] depend primarily on the declaration regime selected in Box 1 (`1 - DECLARATION`), specifically whether the goods are being exported from Cambodia (`EX`) or imported into Cambodia (`IM`).

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Exporter/Consignor Code (TIN)]], [Conditional (C)], [Manual entry / Autocomplete], [#strong[Mandatory (M)] for all export declarations (`EX 1`, `EX 2`, `EX 3`) where the exporter is a registered entity in Cambodia. #strong[Not Applicable (leave blank)] for import declarations (`IM`) where the consignor/supplier is a foreign entity without a Cambodian TIN.],
    [#strong[Exporter Name & Address]], [Mandatory (M)], [Auto-populated / Manual entry], [Required for all declarations. For `EX` declarations, this field is #strong[auto-populated] from the GDCE trader database when a valid #strong[Exporter/Consignor Code (TIN)] is entered. For `IM` declarations, the declarant #strong[manually enters] the full legal name and foreign business address of the overseas supplier/consignor.],
    [#strong[Accreditation / ACR Type]], [Optional / Conditional (C)], [Dropdown selection], [Applicable only when the Cambodian exporter holds an official GDCE trader accreditation (such as BTIM or AEO status under Prakas No. 452 MEF.GDCE) or specific representative classification. Leave blank for standard unaccredited traders and foreign suppliers.],
    [#strong[Accreditation / ACR Code]], [Conditional (C)], [Manual entry / Dropdown selection], [Required if #strong[Accreditation / ACR Type] is selected; records the specific accreditation identifier assigned by GDCE. Leave blank when #strong[Accreditation / ACR Type] is empty.],
  )]
  , kind: table
  )

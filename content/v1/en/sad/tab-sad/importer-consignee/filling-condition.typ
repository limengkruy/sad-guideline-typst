Whether the fields in #strong[8 - Importer/Consignee] require a registered Cambodian Taxpayer Identification Number (TIN) or manual text entry depends on the declaration regime in Box 1 (`1 - DECLARATION`) and whether the trader is a registered commercial entity or an occasional non-registered declarant.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Importer/Consignee Code (TIN)]], [Conditional (C)], [Manual entry / Autocomplete], [#strong[Mandatory (M)] for all import declarations (`IM 4`, `IM 5`, `IM 6`, `IM 7`, `IM 8`, `IM 9`) where the importer is a registered enterprise or organization in Cambodia (or when using the designated occasional trader generic code paired with Box 9). #strong[Not Applicable (leave blank)] for export declarations (`EX`) where the consignee/buyer is a foreign entity outside Cambodia.],
    [#strong[Importer Name & Address]], [Mandatory (M)], [Auto-populated / Manual entry], [Required for all declarations. For `IM` declarations with a registered Cambodian TIN, this field is #strong[auto-populated] from the GDCE trader database. For `EX` declarations, the declarant #strong[manually enters] the full legal name and address of the foreign buyer/consignee.],
    [#strong[Accreditation / ACR Type]], [Optional / Conditional (C)], [Dropdown selection], [Applicable only when the Cambodian importer holds an official GDCE trader accreditation (such as `BTIM` or `AEO` under Prakas No. 452 MEF.GDCE) or specific activity classification. Leave blank for standard unaccredited importers and foreign consignees.],
    [#strong[Accreditation / ACR Code]], [Conditional (C)], [Manual entry / Dropdown selection], [Required when #strong[Accreditation / ACR Type] is selected; specifies the official accreditation code issued by GDCE to that importer. Must be left blank when #strong[Accreditation / ACR Type] is empty.],
  )]
  , kind: table
  )

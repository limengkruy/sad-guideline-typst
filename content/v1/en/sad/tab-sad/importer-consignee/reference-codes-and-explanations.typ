Completion of #strong[8 - Importer/Consignee] uses the official Cambodian Taxpayer Identification Number (TIN) directory and GDCE trader accreditation codes maintained in ASYCUDA World.

=== Importer/Consignee Code (`Importer/Consignee Code (TIN)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Identifier Category], [Format / Structure], [Operational Meaning & Usage],),
    table.hline(),
    [Registered Cambodian Enterprise TIN], [Alphanumeric GDT/GDCE TIN (e.g., `L001-100234567`, `K001-901234567`)], [Mandatory for commercial import declarations (`IM`). Links the declaration to the importer's tax account, CNSW LPCOs/QIP Master List, and customs compliance profile.],
    [Occasional / Non-Registered Importer Code], [Designated GDCE generic occasional code (used with Box 9)], [Used only for non-recurring imports by individuals or entities without a commercial TIN, requiring full personal identification in Box 9 (`9 - Occasional Consignee/Exporter`).],
    [Foreign Buyer / Consignee], [#emph[\(Leave Blank `""`)]], [Used on export declarations (`EX`) where the consignee is located outside Cambodia.],
  )]
  , kind: table
  )

=== Trader Accreditation Codes (`Accreditation / ACR Type` & `Accreditation / ACR Code`)
Under Prakas No. 452 MEF.GDCE (dated 24 April 2013) and subsequent GDCE instructions governing the #strong[Best Trader Incentive Mechanism (BTIM)] and #strong[Authorized Economic Operator (AEO)] program, GDCE grants accreditation codes to compliant importers:

- #strong[Accreditation / ACR Type:] Identifies the accreditation category from the ASYCUDA World dropdown list (such as `BTIM` or `AEO`).
- #strong[Accreditation / ACR Code:] Specifies the unique authorization number assigned by GDCE to the accredited enterprise (for example, `BTIM-KH-0042`).

All fields in #strong[9 - Occasional Consignee/Exporter] are strictly conditional. They are required only when the declaration is lodged for an occasional or non-registered importer/exporter (using the designated occasional trader reference code in Box 8 or Box 2), and must be left blank for regular commercial declarations where a registered enterprise TIN is declared.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Financial Settlement Code]], [Conditional (C)], [Dropdown selection], [Applicable when declaring an occasional import or export transaction; specifies the mode of financial settlement from the GDCE reference list. Leave blank for standard TIN-registered traders.],
    [#strong[Nationality / Country Code]], [Conditional (C)], [Dropdown selection], [#strong[Mandatory (M)] when an occasional trader code is used in Box 8 or Box 2; identifies the two-letter ISO country/nationality code of the individual or occasional entity. Leave blank for standard commercial declarations.],
    [#strong[Identity Document Number]], [Conditional (C)], [Manual entry], [#strong[Mandatory (M)] for occasional trader declarations; records the Cambodian National ID card number, passport number, or official identity document number of the individual. Leave blank for standard commercial declarations.],
    [#strong[ID Validity / Expiry Date]], [Conditional (C)], [Manual entry / Dropdown selection], [#strong[Mandatory (M)] when #strong[Identity Document Number] is entered; records the expiration date (`DD/MM/YYYY`) of the national ID card or passport. Leave blank for standard commercial declarations.],
    [#strong[Occasional Trader Address & Info]], [Conditional (C)], [Manual entry], [#strong[Mandatory (M)] for occasional trader declarations; captures the full legal name, residential or local physical address, and telephone/contact details of the occasional importer or exporter. Leave blank for standard commercial declarations.],
  )]
  , kind: table
  )

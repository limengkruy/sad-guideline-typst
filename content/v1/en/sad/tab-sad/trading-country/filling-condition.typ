The completion requirements for the two fields in #strong[11 - Trading Country] depend on the customs procedure and whether sub-national regional coding is used:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Trading Country Code]], [Mandatory (M)], [Dropdown selection / Manual entry], [Required for commercial import (`IM`) and export (`EX`) declarations. Identifies the 2-letter ISO country code of the commercial seller/invoicing party (for imports) or buyer/purchasing party (for exports).],
    [#strong[Regional / State Code]], [Optional (O) / Conditional (C)], [Dropdown selection / Manual entry], [Optional sub-field used only when a specific regional, provincial, or state sub-division code within the trading country is required by GDCE instructions; ordinarily left blank (`""`) in standard declarations.],
  )]
  , kind: table
  )

When the commercial seller, exporter, and manufacturer are all located in the same country, #strong[Trading Country Code] will carry the same ISO country code as #strong[15 - Country of Export] and #strong[16 - Country of Origin]. When third-party invoicing is used, #strong[Trading Country Code] must reflect the country of the invoice-issuing entity.

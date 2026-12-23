== General Rule
The #strong[SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)] section is #strong[conditionally required] when:

+ The imported goods are subject to a #strong[pre-arrival or clearance-stage CVDS Valuation Approval / Advance Ruling] issued by GDCE (e.g., motor vehicles, heavy machinery, brand-name electronics, or goods with an approved transaction value ruling).
+ The declaration is routed to the #strong[Yellow or Red Lane] for #strong[Customs Valuation Query / Price Verification] by the Customs Valuation Unit, requiring the declarant or customs officer to record the CVDS approval reference and attach supporting price evidence.
+ The importer is claiming an approved #strong[Advance Ruling on Customs Valuation] or #strong[Best Trader Incentive Group (BTIG)] valuation arrangement referenced in #strong[SAD Box 44].

For routine standard declarations where no separate CVDS ruling or valuation query applies, the header fields are auto-populated from the SAD and the CVDS ruling fields remain optional.

#divider()

== Field-by-Field Filling Conditions
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Field Title (EN)], [Condition], [Operational Rule],),
    table.hline(),
    [#strong[Customs Office Code]], [#strong[System Auto-Populated / Mandatory]], [Auto-populated from #strong[SAD Box A] (`Office of Lodgement`).],
    [#strong[Customs Office Name]], [#strong[System Auto-Populated]], [Auto-populated from the GDCE customs office reference table.],
    [#strong[Declaration Model Code]], [#strong[System Auto-Populated / Mandatory]], [Auto-populated from #strong[SAD Box 1 (Sub-box 1)] (typically `IM`).],
    [#strong[CVDS Valuation Approval Ruling Number]], [#strong[Conditional (Mandatory when CVDS ruling applies)]], [Required whenever an official CVDS valuation certificate, advance ruling on valuation, or valuation verification decision has been issued for the shipment.],
    [#strong[Valuation Ruling Approval Date]], [#strong[Conditional (Mandatory when Ruling Number is entered)]], [Required (`DD/MM/YYYY`) whenever #strong[CVDS Valuation Approval Ruling Number] is populated.],
    [#strong[Linked Customs Declaration Number]], [#strong[System Auto-Populated]], [Populated automatically with the SAD `Registration Number` (`C-Number`) upon registration.],
    [#strong[Linked Declaration Registration Date]], [#strong[System Auto-Populated]], [Populated automatically with the SAD `Registration Date` (`DD/MM/YYYY`) upon registration.],
    [#strong[Customs Clearance Office Code]], [#strong[Mandatory (when CVDS tab is used)]], [Defaults to #strong[SAD Box A] or #strong[Box 29]\; select the customs branch conducting actual cargo clearance.],
    [#strong[Customs Clearance Office Name]], [#strong[System Auto-Populated]], [Auto-populated based on #strong[Customs Clearance Office Code].],
    [#strong[Importer Code (TIN)]], [#strong[System Auto-Populated / Mandatory]], [Auto-populated from #strong[SAD Box 8 (`Consignee / Importer TIN`)].],
    [#strong[Importer Name]], [#strong[System Auto-Populated / Mandatory]], [Auto-populated from #strong[SAD Box 8].],
    [#strong[Exporter Code (TIN)]], [#strong[Optional / Conditional]], [Enter the foreign supplier/exporter code if registered in CVDS, or `N/A` / supplier ID for foreign entities (mandatory for domestic export valuation records).],
    [#strong[Exporter Name]], [#strong[System Auto-Populated / Mandatory]], [Auto-populated from #strong[SAD Box 2 (`Exporter / Consignor`)] or entered manually from the commercial invoice.],
    [#strong[CVDS Supporting Documents Grid]], [#strong[Conditional (Mandatory when CVDS ruling or valuation query applies)]], [Must list at least 1 valuation supporting document (e.g., CVDS Approval Certificate, Sales Contract, Manufacturer Price List, or Telegraphic Transfer `T/T` slip) when a CVDS verification is performed.],
  )]
  , kind: table
  )

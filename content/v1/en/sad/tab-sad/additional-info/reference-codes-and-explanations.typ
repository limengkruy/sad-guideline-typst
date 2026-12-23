== Common Attached Document & Permit Codes in Box 44 (`Attached Document Code`)
The table below lists standard document type codes configured in #strong[ASYCUDA World] and the #strong[Cambodia National Single Window (CNSW)] for #strong[Box 44] and the #strong[Attached Document] tab:

#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Document Code], [Document Title / Category], [Issuing Authority / Source], [When Required in Box 44],),
    table.hline(),
    [`001` / `380`], [#strong[Commercial Invoice] (`វិក្កយបត្រពាណិជ្ជកម្ម`)], [Foreign Supplier / Exporter], [#strong[Mandatory] for all commercial import and export SADs.],
    [`002` / `271`], [#strong[Packing List] (`បញ្ជីវេចខ្ចប់ទំនិញ`)], [Foreign Supplier / Exporter], [#strong[Mandatory] for all containerized and packaged shipments.],
    [`003` / `861`], [#strong[Certificate of Origin (C/O --- Form D, Form E, Form RCEP, Form CCFTA, Form AK, etc.)]], [Authorized Issuing Body in Exporting Country (via ASW/CNSW or Original Paper)], [#strong[Mandatory] whenever a preferential tariff rate is claimed in #strong[Box 36] (or for export origin certification).],
    [`705` / `740`], [#strong[Bill of Lading (B/L) / Air Waybill (AWB) / Road Consignment Note]], [Carrier / Shipping Line / Airline], [#strong[Mandatory] for all cargo declarations (cross-referenced with #strong[Box 40]).],
    [`851` / `LPCO`], [#strong[Import / Export Permit or Sanitary & Phytosanitary (SPS) Certificate]], [Line Ministries via CNSW (`MAFF`, `MoH`, `MoE`, `MISTI`, `MME`, `MOC`, `TRC`)], [#strong[Mandatory] for goods listed under #strong[Sub-Decree No. 370 ANKr.BK] (Prohibited and Restricted Goods).],
    [`911` / `QIP`], [#strong[CDC / GDCE Qualified Investment Project (QIP) Master List Approval]], [Council for the Development of Cambodia (`CDC`) & `GDCE` via CNSW], [#strong[Mandatory] when claiming QIP duty/tax exemption (`030`/`032`) in #strong[Box 37].],
    [`912` / `EXM`], [#strong[MEF / GDCE Duty and Tax Exemption Authorization Letter]], [Ministry of Economy and Finance (`MEF`) / `GDCE`], [#strong[Mandatory] for diplomatic (`001`), grant-aid (`010`/`020`), or special statutory exemptions in #strong[Box 37].],
  )]
  , kind: table
  )

#divider()

== Sub-Field Usage Summary for Quota Write-Off
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Box 44 Sub-Field], [Role in CNSW / ASYCUDA World Quota Management],),
    table.hline(),
    [#strong[`License / Permit Reference Number`]], [Links the item line to the specific electronic permit or QIP Master List ID stored in the ASYCUDA World license server.],
    [#strong[`Deducted Value from License`]], [Deducts the declared item value from the permit's remaining value ceiling.],
    [#strong[`Deducted Quantity from License`]], [Deducts the declared item quantity (`KGM`, `U`, `LTR`, `MTK`) from the permit's remaining quantity ceiling.],
  )]
  , kind: table
  )

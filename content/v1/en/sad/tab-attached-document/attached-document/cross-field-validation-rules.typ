ASYCUDAWorld performs automated cross-checks between the #strong[SAD - Attached Document] tab, the SAD Item Segment (#strong[Boxes 31, 33, 35, 36, 37, 38, 40, 41, 42, and 44]), the #strong[Cambodia National Single Window (NSW)] license database, and the #strong[Scanned Document] tab.

#divider()

== 1. Synchronization with SAD Item Segment and Box 44
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[ATD-01]], [#strong[Associated Item Number] ↔ #strong[Number of Items] (`Box 5` / `Box 32`)], [#strong[Associated Item Number] must be `0` (declaration-level) or an integer between `1` and #strong[Number of Items]. Referencing an item number greater than #strong[Number of Items] triggers an immediate validation error.],
    [#strong[ATD-02]], [#strong[Attached Supporting Documents List] ↔ #strong[Box 44]], [Every document registered with an #strong[Associated Item Number] $gt.eq 1$ (and header-level documents linked to items) automatically populates the document summary codes and references in #strong[Box 44] of the respective item.],
    [#strong[ATD-03]], [#strong[Attached Document Code] (Transport Document) ↔ #strong[Box 25] & #strong[Box 40]], [The transport document registered (`705` Bill of Lading for sea mode `1`, `740` Air Waybill for air mode `4`, `730` Road Manifest/Waybill for road mode `3`) must match the mode of transport in #strong[Box 25] and the cargo manifest / transport document reference in #strong[Box 40].],
    [#strong[ATD-04]], [#strong[Attached Document Code] (Certificate of Origin) ↔ #strong[Box 34] & #strong[Box 36]], [If a preferential tariff code (`AFTA`, `ACFTA`, `AKFTA`, `AJCEP`, `AANZFTA`, `RCEP`, `CCFTA`, `CKFTA`) is declared in #strong[Box 36], the matching #strong[Certificate of Origin (C/O)] document code must be present for that #strong[Associated Item Number], and its issuing country must match #strong[Box 34 (Country of Origin)].],
    [#strong[ATD-05]], [#strong[Attached Document Issue Date] ↔ #strong[Registration Date]], [The #strong[Attached Document Issue Date] must be on or before the SAD #strong[Registration Date] (`Attached Document Issue Date <= Registration Date`).],
  )]
  , kind: table
  )

#divider()

== 2. License, Permit, and QIP Master List Write-Off Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[ATD-06]], [#strong[Attached Document Reference Number] ↔ #strong[Importer TIN (`Box 8`)]], [When an electronic import/export license, SPS permit, or QIP CDC Master List is referenced in #strong[Attached Document Reference Number], ASYCUDAWorld verifies that the permit is active, un-expired, and issued to the #strong[Importer/Consignee TIN] declared in #strong[Box 8] (or Exporter in #strong[Box 2]).],
    [#strong[ATD-07]], [#strong[License / Permit Line Item Number] ↔ #strong[Box 33 (Commodity Code)]], [The HS/AHTN commodity code declared in #strong[Box 33] for the #strong[Associated Item Number] must match the approved HS code on the specified #strong[License / Permit Line Item Number].],
    [#strong[ATD-08]], [#strong[License Written-Off Value Amount] & #strong[License Deduction Unit of Measurement] ↔ #strong[Box 35 / Box 38 / Box 41 / Box 42]], [The #strong[License Written-Off Value Amount] and #strong[License Deduction Unit of Measurement] must match the declared item quantity (`Box 38 Net Mass` for `KGM`, `Box 41 Supplementary Units` for `NMB`/`LTR`, or `Box 42 Item Price` for value-based permits) and must be $lt.eq$ the remaining unutilized balance on the permit line item.],
    [#strong[ATD-09]], [#strong[Attached Supporting Documents List] ↔ #strong[Scanned Document Tab]], [Every document listed in #strong[Attached Supporting Documents List] must have a corresponding legible PDF/image uploaded in the #strong[Scanned Document] tab (or transmitted electronically via `NSW` / `ASW`).],
  )]
  , kind: table
  )

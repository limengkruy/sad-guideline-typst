Uploading legible digital scans in the #strong[SAD - Scanned Document] tab is #strong[mandatory] for all commercial customs declarations lodged in ASYCUDAWorld so that customs officers can verify the declared data against the original commercial and regulatory documents.

#divider()

== Summary Condition Matrix
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element Group], [Import (`IM 4`, `IM 5`, `IM 6`, `IM 7`)], [Export (`EX 1`, `EX 2`, `EX 3`)], [Transit (`TR 8`)],),
    table.hline(),
    [#strong[Customs Office Code, Customs Office Name, Model of Declaration, General Regime]], [#strong[System-Populated] (From Box A & Box 1)], [#strong[System-Populated] (From Box A & Box 1)], [#strong[System-Populated]],
    [#strong[Registration Year, Registration Serial, Registration Number, Registration Date]], [#strong[System-Generated] (Upon Registration)], [#strong[System-Generated] (Upon Registration)], [#strong[System-Generated]],
    [#strong[Declarant Reference Year, Declarant Reference Number]], [#strong[System-Populated] (From Box 7)], [#strong[System-Populated] (From Box 7)], [#strong[System-Populated]],
    [#strong[Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, Assessment Date]], [#strong[System-Generated] (Upon Assessment)], [#strong[System-Generated] (Upon Assessment)], [#strong[System-Generated]],
    [#strong[Number of Items, Declarant Name, Declarant Code]], [#strong[System-Populated] (From Box 5 & Box 14)], [#strong[System-Populated] (From Box 5 & Box 14)], [#strong[System-Populated]],
    [#strong[Company Code (TIN)]], [#strong[System-Populated] (From Box 8 Importer TIN)], [#strong[System-Populated] (From Box 2 Exporter TIN)], [#strong[System-Populated]],
    [#strong[Scanned Electronic Files List]], [#strong[Mandatory] --- Must contain legible scans of all documents registered on the Attached Document tab], [#strong[Mandatory] --- Must contain legible scans of all export documents], [#strong[Mandatory] --- Transit manifest, invoice, and packing list scans],
  )]
  , kind: table
  )

#divider()

== Detailed Condition Rules
=== 1. One-to-One Correspondence with the Attached Document Tab
- Every supporting document registered in the #strong[SAD - Attached Document] tab (Commercial Invoice, Packing List, Bill of Lading / Air Waybill / Road Manifest, Freight/Insurance Invoice, Certificate of Origin, QIP Master List, or Ministry Import/Export Permit) must have a corresponding scanned file uploaded in #strong[Scanned Electronic Files List] (unless the document is already transmitted as a native electronic dataset via the ASEAN Single Window `tab-asw-scanned-document` or Cambodia National Single Window `NSW`, where attaching the PDF copy is still recommended for rapid officer review).

=== 2. Mandatory Scans for Yellow and Red Lane Documentary Verification
- When ASYCUDAWorld's selectivity engine assigns a declaration to the #strong[Yellow Lane] (Documentary Check) or #strong[Red Lane] (Documentary Check + Physical Inspection), the Customs Verification Officer opens the #strong[Scanned Electronic Files List] immediately to audit:
  + #strong[Commercial Invoice (`001`)] --- verifying buyer/seller identity, description of goods, quantities, unit prices, currency, and Incoterms;
  + #strong[Packing List (`002`)] --- verifying package counts, net mass (`Box 38`), and gross mass (`Box 35`);
  + #strong[Transport Document (`705` / `740` / `730`)] --- verifying consignee, port of loading, container numbers, gross weight, and freight charges;
  + #strong[Preferential Certificate of Origin (`861`--`870`)] --- verifying overleaf notes, authorized signatures/seals, origin criteria, and third-party invoicing details;
  + #strong[Permits / Tax Exemption Letters (`851`--`857`)] --- verifying validity dates, HS codes, and approved quantities.

=== 3. Additional Supporting Scans for Valuation or Classification Queries
- If a Customs Valuation or Classification Officer issues an electronic query on the declaration, the declarant may be required to upload supplementary scanned evidence in #strong[Scanned Electronic Files List] (such as bank telegraphic transfer `T/T` slips, sales contracts, product technical data sheets, catalog specifications, or royalty agreements).

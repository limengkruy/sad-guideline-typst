ASYCUDAWorld and Customs Verification Officers enforce strict cross-checks between the #strong[SAD - Scanned Document] tab, the #strong[SAD - Attached Document] tab, and the data declared across the SAD Header and Item Segments.

#divider()

== 1. System Synchronization Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[SCD-01]], [#strong[Customs Office Code], #strong[Model of Declaration], #strong[General Regime], #strong[Number of Items] ↔ #strong[SAD Header (`Boxes A, 1, 5`)]], [All declaration identification fields on the #strong[SAD - Scanned Document] tab are read-only mirrors of the main SAD Header.],
    [#strong[SCD-02]], [#strong[Declarant Code], #strong[Declarant Name] ↔ #strong[Box 14]], [Synchronized automatically with #strong[Box 14 (Declarant/Representative)].],
    [#strong[SCD-03]], [#strong[Company Code (TIN)] ↔ #strong[Box 8 / Box 2]], [For import regimes (`IM`), #strong[Company Code (TIN)] must match the Importer/Consignee TIN in #strong[Box 8]. For export regimes (`EX`), it must match the Exporter/Consignor TIN in #strong[Box 2].],
  )]
  , kind: table
  )

#divider()

== 2. Documentary Reconciliation Rules (`Scanned Document` ↔ `Attached Document` ↔ `SAD Boxes`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[SCD-04]], [#strong[Scanned Electronic Files List] ↔ #strong[Attached Supporting Documents List (`tab-attached-document`)]], [Every document registered in the #strong[Attached Supporting Documents List] on the #strong[Attached Document] tab must have a corresponding electronic file uploaded in #strong[Scanned Electronic Files List] with matching document type code and reference number.],
    [#strong[SCD-05]], [Uploaded #strong[Commercial Invoice (`001`)] Scan ↔ #strong[Boxes 2, 8, 20, 22, 42]], [The scanned Commercial Invoice in #strong[Scanned Electronic Files List] must visually substantiate the Exporter (`Box 2`), Importer (`Box 8`), Incoterms (`Box 20`), Currency & Total Invoice Amount (`Box 22`), and Item Prices (`Box 42`).],
    [#strong[SCD-06]], [Uploaded #strong[Packing List (`002`)] & #strong[Transport Document (`705`/`740`/`730`)] Scans ↔ #strong[Boxes 6, 18, 21, 31, 35, 38]], [The scanned Packing List and Bill of Lading / Air Waybill must substantiate the Total Packages (`Box 6`), Vessel/Truck ID (`Box 18`/`21`), Container Numbers (`Box 31`), Gross Mass (`Box 35`), and Net Mass (`Box 38`).],
    [#strong[SCD-07]], [Uploaded #strong[Certificate of Origin (`861`--`870`)] Scan ↔ #strong[Boxes 33, 34, 36]], [When preferential duty is claimed in #strong[Box 36], the scanned Certificate of Origin in #strong[Scanned Electronic Files List] must match the Country of Origin (`Box 34`), HS Code (`Box 33`), invoice number/date, and contain valid issuing authority signatures/seals (or match the electronic dataset in `tab-asw-scanned-document`).],
  )]
  , kind: table
  )

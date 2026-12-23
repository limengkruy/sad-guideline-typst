This reference guide outlines the file format specifications, document naming conventions, and standard document type mappings used in the #strong[Scanned Electronic Files List] on the #strong[SAD - Scanned Document] tab.

#divider()

== 1. Technical Specifications for Uploaded Scanned Files
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Parameter], [Standard Requirement], [Operational Explanation],),
    table.hline(),
    [#strong[Preferred File Format]], [`application/pdf` (`.pdf`)], [Multi-page documents (such as a 5-page Commercial Invoice or 10-page Packing List) should be combined into a single `.pdf` file per document reference.],
    [#strong[Alternative Image Formats]], [`image/jpeg` (`.jpg`, `.jpeg`), `image/png` (`.png`)], [Acceptable for single-page documents or container/cargo inspection photos.],
    [#strong[Recommended Scan Resolution]], [`200 DPI` `300 DPI`], [Ensures legibility of small fonts, stamps, and barcodes without creating excessively large files.],
    [#strong[Maximum File Size per Upload]], [Up to `5 MB` per file (depending on GDCE server configuration)], [Compress oversized high-DPI color PDFs using standard PDF optimization while preserving full text and stamp legibility.],
    [#strong[File Name Characters]], [Standard alphanumeric ASCII (`A-Z`, `0-9`, `-`, `_`, `.`)], [Avoid spaces, slashes (`/`, `\`), or special punctuation (`#`, `%`, `&`, `?`) in uploaded file names.],
  )]
  , kind: table
  )

#divider()

== 2. Recommended File Naming Convention for Scanned Electronic Files List
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Document Category], [Attached Document Code], [Recommended File Name Pattern], [Example File Name],),
    table.hline(),
    [#strong[Commercial Invoice]], [`001` / `380`], [`INV_<InvoiceNo>.pdf`], [`INV_SH_2026_0994.pdf`],
    [#strong[Packing List]], [`002` / `271`], [`PL_<PackingListNo>.pdf`], [`PL_SH_2026_0994.pdf`],
    [#strong[Bill of Lading (B/L)]], [`705`], [`BL_<BillOfLadingNo>.pdf`], [`BL_COSU6391827410.pdf`],
    [#strong[Air Waybill (AWB)]], [`740`], [`AWB_<AirWaybillNo>.pdf`], [`AWB_176_89201923.pdf`],
    [#strong[Road Manifest / Waybill]], [`730`], [`ROAD_<ManifestNo>.pdf`], [`ROAD_POP_2026_1102.pdf`],
    [#strong[Certificate of Origin (C/O)]], [`861`--`870`], [`CO_<FormType>_<CONumber>.pdf`], [`CO_FORME_E26440182930112.pdf`],
    [#strong[QIP CDC Master List]], [`851`], [`CDC_ML_<MasterListNo>.pdf`], [`CDC_ML_2026_00418.pdf`],
    [#strong[Ministry Permit / SPS]], [`852`--`856`], [`PERMIT_<Ministry>_<PermitNo>.pdf`], [`PERMIT_MAFF_2026_09214.pdf`],
    [#strong[Insurance Policy]], [`004`], [`INS_<PolicyNo>.pdf`], [`INS_MAR_2026_5512.pdf`],
  )]
  , kind: table
  )

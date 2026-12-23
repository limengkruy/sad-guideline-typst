This section explains how to prepare, name, upload, and verify electronic supporting documents in the #strong[SAD - Scanned Document] tab of ASYCUDAWorld.

#divider()

== Step-by-Step Filling Method
=== Step 1: Prepare Digital Scans According to GDCE Standards
+ Scan each original supporting document (Commercial Invoice, Packing List, Bill of Lading / Air Waybill, Certificate of Origin, Permit, etc.) in #strong[PDF format (`.pdf`)] (or supported image formats `.jpg` / `.png` where permitted).
+ Recommended scanning settings:
  - #strong[Resolution:] `200 DPI` to `300 DPI` (ensuring all stamps, signatures, HS codes, and fine print on Certificates of Origin and Bills of Lading are sharp and readable).
  - #strong[Color Mode:] Color scan (`24-bit color`) is strongly recommended for #strong[Certificates of Origin (C/O)] and #strong[Official Permits/Stamps] so customs officers can verify authentic ink stamps and security features; grayscale (`8-bit`) is acceptable for multi-page Packing Lists.
  - #strong[File Naming Convention:] Use clear, descriptive ASCII file names without special characters (e.g., `INV-SH-2026-0994.pdf`, `BL-COSU6391827410.pdf`, `CO-FORME-E26440182930112.pdf`).

=== Step 2: Upload Files to the Scanned Electronic Files List
+ Open the #strong[Scanned Document] tab on the SAD.
+ Verify that the header identification fields (#strong[Customs Office Code], #strong[Model of Declaration], #strong[General Regime], #strong[Declarant Reference Number], #strong[Declarant Code], and #strong[Company Code (TIN)]) are automatically synchronized from the main SAD.
+ Click the upload/attach action in the #strong[Scanned Electronic Files List] grid, select the document category/reference corresponding to the row in the #strong[Attached Document] tab, and browse to select the prepared `.pdf` file from your workstation.
+ Repeat for each required supporting document until all rows in the #strong[Attached Supporting Documents List] have their corresponding digital file listed in #strong[Scanned Electronic Files List].
+ Click the preview/open icon on each uploaded row in #strong[Scanned Electronic Files List] to confirm that the file opens without corruption and that all pages are oriented upright.

#divider()

== Field-Level Data Validation Table
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Customs Office Code]], [Text], [5 uppercase alphanumeric (`[A-Z0-9]{5}`)], [Read-only; synchronized with Box A.],
    [#strong[Customs Office Name]], [Text], [Up to 50 characters], [Read-only; auto-populated from Customs Office Code.],
    [#strong[Model of Declaration]], [Text], [2 uppercase letters (`IM`, `EX`, etc.)], [Read-only; synchronized with Box 1.],
    [#strong[General Regime]], [Text], [1 digit (`1`--`9`)], [Read-only; synchronized with Box 1.],
    [#strong[Registration Year]], [Number], [4-digit year (`YYYY`)], [System-generated upon registration.],
    [#strong[Registration Serial]], [Text], [1 uppercase letter (`C`, etc.)], [System-generated upon registration.],
    [#strong[Registration Number]], [Number], [Integer `(1..999999)`], [System-generated sequential registration number.],
    [#strong[Registration Date]], [Text], [Date (`DD/MM/YYYY`)], [System-generated registration date.],
    [#strong[Declarant Reference Year]], [Number], [4-digit year (`YYYY`)], [Synchronized with Box 7.],
    [#strong[Declarant Reference Number]], [Text], [Up to 35 characters], [Synchronized with Box 7.],
    [#strong[Assessment Year]], [Number], [4-digit year (`YYYY`)], [System-generated upon assessment.],
    [#strong[Assessment Serial]], [Text], [1 uppercase letter (`A`, etc.)], [System-generated upon assessment.],
    [#strong[Assessment Number]], [Number], [Integer `(1..999999)`], [System-generated sequential assessment number.],
    [#strong[Post Entry Amendment Number]], [Number], [Integer `(0..99)`], [`0` for initial assessment; increments for post-entry amendments.],
    [#strong[Assessment Date]], [Text], [Date (`DD/MM/YYYY`)], [System-generated assessment date.],
    [#strong[Number of Items]], [Number], [Integer `(1..999)`], [Synchronized with Box 5.],
    [#strong[Declarant Name]], [Text], [Up to 70 characters], [Synchronized with Box 14.],
    [#strong[Declarant Code]], [Text], [Alphanumeric code], [Synchronized with Box 14.],
    [#strong[Company Code (TIN)]], [Text], [Up to 18 characters], [Synchronized with Box 8 (Imports) or Box 2 (Exports).],
    [#strong[Scanned Electronic Files List]], [List / Array], [Structured file attachment objects], [Each entry must reference a valid non-empty `.pdf`/`.jpg`/`.png` file within the ASYCUDAWorld file size limit (typically $lt.eq 5 upright(" MB")$ per file) and correspond to a registered document.],
  )]
  , kind: table
  )

== Step-by-Step Filling Method
=== Office of Destination Code
+ #strong[Determine Whether the Declaration Is a Transit Regime:]
  - Check Box 1 (`Declaration Type Code` / `Customs Regime Code`) and Box 37 (`Extended Procedure Code (4-digit)`).
  - If the SAD is a standard import (`IM 4`), export (`EX 1`), or warehousing entry (`IM 7`), #strong[leave all three sub-fields in Box 53 blank (`""`)].
+ #strong[Select the Destination Customs Office (for `IM 8` / `TR 8` Transit):]
  - Click the dropdown list or press `F4` in #strong[Office of Destination Code] and select the exact 5-character GDCE customs office code where the physical transit journey will end (for example, `KHPSEZ` for Phnom Penh SEZ Customs Office, `KHPPN` for Phnom Penh Dry Port Customs Office, or `KHPPT` for Poipet International Border Checkpoint).
  - Ensure that the selected #strong[Office of Destination Code] is different from the #strong[Office of Departure] (Box A / Box C).

=== Office of Destination Name
+ #strong[Verify Auto-Populated Office Title:]
  - Upon selecting the #strong[Office of Destination Code], ASYCUDA World automatically populates #strong[Office of Destination Name] from its reference table. Do not manually alter the system-populated office name.

=== Country of Destination Office Code
+ #strong[Select or Verify the 2-Letter ISO Country Code:]
  - For all national transit movements terminating at an inland Cambodian dry port, SEZ, or Cambodian border exit checkpoint, select or verify `"KH"` (Cambodia).
  - For regional cross-border transit declarations lodged under the ASEAN Customs Transit System (`ACTS`), select the 2-letter ISO country code of the final ASEAN destination office (e.g., `"TH"`, `"VN"`, `"MY"`, `"SG"`).

== Technical Validation Specifications
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Field Title (EN)], [Field Title (KH)], [Data Type], [Format & Validation Rules],),
    table.hline(),
    [`Office of Destination Code`], [`កូដការិយាល័យគយគម្យដ្ឋាន`], [`text`], [5-character uppercase alphanumeric customs office code (`KHxxx`) validated against the active GDCE office reference table; or `""` for non-transit.],
    [`Office of Destination Name`], [`ឈ្មោះការិយាល័យគយគម្យដ្ឋាន`], [`text`], [System auto-populated official office name; or `""` for non-transit.],
    [`Country of Destination Office Code`], [`កូដប្រទេសនៃការិយាល័យគយគម្យដ្ឋាន`], [`text`], [2-letter uppercase ISO 3166-1 alpha-2 country code (`"KH"`, `"TH"`, `"VN"`, etc.); or `""` for non-transit.],
  )]
  , kind: table
  )

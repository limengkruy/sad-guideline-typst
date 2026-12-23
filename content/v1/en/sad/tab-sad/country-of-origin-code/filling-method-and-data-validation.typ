=== Step-by-Step Filling Method
+ #strong[Country of Origin Code (34a):]
  - Verify the country of origin of the item from the Certificate of Origin (e.g., Form D, Form E, Form AK, Form RCEP, Form CCFTA, Form CKFTA), commercial invoice, packing list, and product markings.
  - Enter the 2-letter uppercase ISO 3166-1 alpha-2 country code in #strong[Country of Origin Code (34a)] (e.g., `CN`, `TH`, `VN`, `JP`, `KH`) or select it from the ASYCUDA World country reference lookup (`F9`).
+ #strong[Origin Region Code:]
  - Leave #strong[Origin Region Code] blank `""` unless a specific regional code is required by a national regulatory instruction.

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Country of Origin Code (34a)]], [`text`], [Exactly 2 uppercase letters (`^[A-Z]{2}$`)], [Must exist as a valid sovereign country/territory code in the ASYCUDA World Country Reference Table (`CTY.TAB`). Special multi-origin indicator `"M"` is forbidden at the item level in Box 34a.],
    [#strong[Origin Region Code]], [`text`], [0 to 4 alphanumeric characters], [Optional sub-code; typically left empty `""`.],
  )]
  , kind: table
  )

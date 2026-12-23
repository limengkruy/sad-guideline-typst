=== Step-by-Step Filling Method
+ #strong[Place of Loading/Discharge Code:]
  - Verify the actual port of discharge (for imports) or port of loading (for exports) shown on the Bill of Lading (B/L), Air Waybill (AWB), or Road Consignment Note / Cargo Manifest.
  - Select or type the 5-character uppercase #strong[UN/LOCODE] in #strong[Place of Loading/Discharge Code] (e.g., `KHKOS`, `KHPNH`, `KHBAV`, `KHPOP`, `KHKTI`).
  - Press `Tab` or select from the ASYCUDA World reference list (`F9` lookup).
+ #strong[Place of Loading/Discharge Name:]
  - Confirm that #strong[Place of Loading/Discharge Name] automatically displays the official location name corresponding to the selected code (e.g., `Sihanoukville`, `Phnom Penh`, `Bavet`, `Poipet`).

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Place of Loading/Discharge Code]], [`text`], [Exactly 5 uppercase alphanumeric characters (`^[A-Z]{2}[A-Z0-9]{3}$`)], [Must exist in the active ASYCUDA World UN/LOCODE and National Location Reference Table (`UNLOC.TAB`). For domestic loading/discharge points in Cambodia, the code begins with the prefix `KH`.],
    [#strong[Place of Loading/Discharge Name]], [`text`], [1 to 35 characters], [Automatically populated from the reference table when a valid code is selected in #strong[Place of Loading/Discharge Code]. Cannot be left blank when a location code is declared.],
  )]
  , kind: table
  )

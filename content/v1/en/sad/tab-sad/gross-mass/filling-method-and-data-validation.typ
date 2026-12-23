=== Step-by-Step Filling Method
+ #strong[Verify Transport & Packing Documents:]
  - Check the gross weight stated on the Bill of Lading (B/L), Air Waybill (AWB), Road Consignment Note, and Packing List.
  - If the weight on the commercial documents is expressed in #strong[metric tons (`MT` / `t`)], #strong[grams (`g`)], or #strong[pounds (`lb`)], convert it accurately into #strong[kilograms (`kg`)] before entry:
    - $1 upright(" metric ton (MT)") = 1\,000 upright(" kg")$
    - $1 upright(" pound (lb)") approx 0.453592 upright(" kg")$
+ #strong[Enter Gross Mass (kg):]
  - Type the numeric value in kilograms into #strong[Gross Mass (kg)] without thousand separators or unit symbols (e.g., enter `12500.5` rather than `12,500.50 kg`).
  - Verify that the entered #strong[Gross Mass (kg)] is greater than or equal to #strong[Net Mass (kg)] in Box 38.

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Precision], [Validation Rule],),
    table.hline(),
    [#strong[Gross Mass (kg)]], [`number`], [Positive decimal number (`> 0`), up to 3 decimal places], [Must be strictly greater than `0` (`> 0`). Must be greater than or equal to #strong[Net Mass (kg)] declared in Box 38 (`Box 35 >= Box 38`).],
  )]
  , kind: table
  )

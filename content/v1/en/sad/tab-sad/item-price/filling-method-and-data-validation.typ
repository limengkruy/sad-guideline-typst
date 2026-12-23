=== Step-by-Step Filling Method
+ #strong[Verify Commercial Invoice Line Amounts:]
  - Check the extended line total ($upright("Unit Price") times upright("Quantity")$) for the item on the Commercial Invoice in the currency declared in Box 22 (`Invoice Currency Code (Sub-box 1)`).
+ #strong[Enter Item Commercial Price (Foreign Currency):]
  - Enter the numeric amount (up to 2 decimal places, using `.` as the decimal separator and no thousand separators or currency symbols) in #strong[Item Commercial Price (Foreign Currency)] on the SAD Item Segment or via the #strong[Valuation Note (`tab-valuation-note`)] Item tab.
  - Verify that after entering all item lines on the SAD, the sum of Box 42 across all items equals Box 22 (`Total Commercial Invoice Amount (Sub-box 2)`).

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Precision], [Validation Rule],),
    table.hline(),
    [#strong[Item Commercial Price (Foreign Currency)]], [`number`], [Positive decimal number (`> 0`), up to 2 decimal places], [Must be strictly greater than `0` (`> 0`). The sum of #strong[Item Commercial Price (Foreign Currency)] across all items must equal `Total Commercial Invoice Amount (Sub-box 2)` in Box 22.],
  )]
  , kind: table
  )

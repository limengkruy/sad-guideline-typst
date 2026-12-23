=== Step-by-Step Filling Method
+ #strong[HS Commodity Code (8-digit):]
  - Classify the goods strictly in accordance with the #strong[General Rules for the Interpretation of the Harmonized System (GIRs 1--6)], Section Notes, Chapter Notes, and the official #strong[Cambodia Customs Tariff (AHTN 2022)].
  - Enter the 8-digit numeric code in #strong[HS Commodity Code (8-digit)] without dots or spaces (e.g., type `61091020` rather than `6109.10.20`).
  - Use the ASYCUDA World tariff lookup (`F9`) to verify the official tariff description and supplementary unit requirement.
+ #strong[National Precision Code 2:]
  - Select the applicable 2-digit national precision code in #strong[National Precision Code 2] (e.g., `00` for standard single-rate tariff lines, or `01`, `02` where multiple national sub-lines exist under the same 8-digit AHTN code).
+ #strong[National Precision Code 3, National Precision Code 4, and National Precision Code 5:]
  - Leave blank `""` unless the selected tariff line in ASYCUDA World specifically prompts for an additional precision code.

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[HS Commodity Code (8-digit)]], [`text`], [Exactly 8 numeric digits (`^[0-9]{8}$`)], [Must exist as an active 8-digit code in the Cambodia Customs Tariff Reference Table (`TAR.TAB`) effective on the date of registration of the SAD.],
    [#strong[National Precision Code 2]], [`text`], [2 numeric/alphanumeric characters (`^[0-9A-Z]{2}$`)], [Must form a valid combination with #strong[HS Commodity Code (8-digit)] in the ASYCUDA World national tariff schedule (default `00`).],
    [#strong[National Precision Code 3]], [`text`], [0 to 4 characters], [Optional/conditional national precision sub-code validated against `TAR.TAB`.],
    [#strong[National Precision Code 4]], [`text`], [0 to 4 characters], [Optional/conditional national precision sub-code validated against `TAR.TAB`.],
    [#strong[National Precision Code 5]], [`text`], [0 to 4 characters], [Optional/conditional national precision sub-code validated against `TAR.TAB`.],
  )]
  , kind: table
  )

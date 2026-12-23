== Step-by-Step Filling Guide
=== Tariff Preference Code
+ #strong[Verify FTA Tariff Schedule Advantage]: Before entering a code, check the current Cambodia Customs Tariff Book for the 8-digit AHTN code declared in #strong[Box 33] to confirm that the preferential tariff rate under the target FTA is actually lower than the standard MFN rate (and that the HS code is not on the Cambodia Exclusion List / General Exception List for that agreement).
+ #strong[Select Agreement Code from Reference Table]: In the item segment of the SAD, navigate to #strong[Box 36 (Tariff Preference)] and select the valid uppercase agreement code from the ASYCUDA World reference list (for example, `ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`, `AKFTA`, `AJCEP`, `AIFTA`, `AANZFTA`, `AHKFTA`).
+ #strong[Leave Blank for Normal MFN Rate]: If no preferential tariff rate is claimed for the item line, leave the field completely blank (`""`).
+ #strong[Verify Tax Assessment Recalculation]: After entering the code, verify in #strong[Box 47 (Calculation of Taxes)] that the customs duty (`CD`) tax base and rate reflect the preferential schedule rate and that the supporting C/O reference is attached to the item line in the #strong[Attached Document] tab.

#divider()

== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Validation Rule], [System Check in ASYCUDA World], [Error / Rejection Behavior],),
    table.hline(),
    [#strong[Reference Table Lookup]], [If non-empty, the string entered in `Tariff Preference Code` must exist in the active GDCE Preferential Tariff Agreement master table and be valid on the SAD registration date.], [Hard rejection: `"Invalid Tariff Preference Code"` if an unrecognized code or typo (e.g., `FORM-E` instead of `ACFTA`) is entered.],
    [#strong[HS Tariff Schedule Mapping]], [The system checks whether the 8-digit HS code in #strong[Box 33] has an active preferential rate entry under the selected agreement code.], [If the commodity is excluded from tariff concessions under that FTA, the system retains the MFN rate or flags a warning/error.],
    [#strong[Formatting Discipline]], [Uppercase alphanumeric string (`A-Z`, `0-9`) without leading/trailing spaces or punctuation.], [Whitespace or invalid characters cause reference lookup failure.],
  )]
  , kind: table
  )

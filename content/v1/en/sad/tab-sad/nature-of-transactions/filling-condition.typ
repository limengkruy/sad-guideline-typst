The completion of #strong[24 - Nature of Transaction] is required for import (`IM`) and export (`EX`) declarations to classify the commercial and financial nature of the consignment:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Primary Transaction Code (Sub-box 1)]], [Mandatory (M) / Conditional (C)], [Dropdown selection / Manual entry], [Required for commercial import (`IM`) and export (`EX`) declarations. Identifies the primary 1-digit transaction category (such as `1` for outright purchase/sale, `2` for return/replacement, `3` for free-of-charge/aid). Optional or not applicable only for pure international transit (`TT`/`TR` / `IM 8`) where no commercial transaction occurs in Cambodia.],
    [#strong[Secondary Transaction Code (Sub-box 2)]], [Mandatory (M) / Conditional (C)], [Dropdown selection / Manual entry], [Completed alongside #strong[Primary Transaction Code (Sub-box 1)] to specify the 2nd-digit sub-transaction classification (typically `0` for a standard transaction when no specific sub-category is differentiated, or `1`--`9` per the active ASYCUDA World reference list).],
  )]
  , kind: table
  )

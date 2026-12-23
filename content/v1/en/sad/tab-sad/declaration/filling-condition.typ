#strong[1 - DECLARATION] must be completed at the beginning of every SAD data-entry session right after selecting the customs office in Box A, as ASYCUDA World uses these sub-boxes to determine the form behavior for all subsequent fields.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Declaration Model (Sub-box 1)]], [Mandatory (M)], [Dropdown selection], [Required for all SAD submissions (`IM` for import regimes, `EX` for export regimes, or `TT`/`TR` for transit regimes).],
    [#strong[General Procedure Code (Sub-box 2)]], [Mandatory (M)], [Dropdown selection], [Required for all import and export declarations to specify the single-digit general procedure (e.g., `4` for home use, `1` for permanent export, `5` for temporary admission, `7` for warehousing, `8` for transit).],
    [#strong[Transit/Sub-Model Code (Sub-box 3)]], [Conditional (C)], [Dropdown selection / Auto-populated], [Required only when lodging a customs transit declaration (where #strong[Declaration Model (Sub-box 1)] is `TT`/`TR` or #strong[General Procedure Code (Sub-box 2)] is `8`), such as `T1` or `TR`. Must be left blank (`""`) for standard import and export declarations (`IM 4`, `EX 1`, etc.).],
  )]
  , kind: table
  )

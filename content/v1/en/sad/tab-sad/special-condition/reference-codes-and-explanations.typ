#strong[13 - Special Conditions] combines an optional reference code lookup from the GDCE ASYCUDA World configuration with a standardized calendar deadline field for temporary regimes.

=== Special Condition Code (`Special Condition Code`)
#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Field Value], [Meaning & Operational Context],),
    table.hline(),
    [#emph[\(Blank `""`)]], [Standard customs processing (default for regular import, export, warehousing, and transit declarations).],
    [Active GDCE Special Condition Code (e.g., `SC01` / system-configured code from dropdown)], [Used only when a specific special clearance condition code is active in the live ASYCUDA World dropdown list and authorized by GDCE for the consignment (such as designated priority or special temporary clearance arrangements). #emph[\(Note: Always select from the live ASYCUDA World dropdown list rather than typing unverified codes.)]],
  )]
  , kind: table
  )

=== Return / Re-export Date (`Return / Re-export Date`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Regime in Box 1], [Date Format], [Operational Rule],),
    table.hline(),
    [`IM 5` (Temporary Admission)], [`DD/MM/YYYY`], [Mandatory re-exportation deadline granted by GDCE (typically up to 12 months from importation or as specified in the authorization letter, e.g., `18/03/2026`).],
    [`EX 2` (Temporary Export)], [`DD/MM/YYYY`], [Mandatory return/re-importation deadline granted by GDCE for goods sent abroad temporarily for repair, exhibition, or processing.],
    [`IM 4`, `EX 1`, etc.], [#emph[\(Blank `""`)]], [Not applicable for definitive import or export regimes.],
  )]
  , kind: table
  )

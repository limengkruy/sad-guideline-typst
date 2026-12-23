The fields in #strong[A - OFFICE OF LODGEMENT/DESTINATION] combine mandatory user selections, conditional pre-arrival workflow indicators, and system-generated registration data. Whether a specific field is entered by the declarant or populated automatically by ASYCUDA World depends on the declaration stage (initial lodgement, pre-arrival submission, or post-arrival registration) and the applicable customs regime.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Office Code]], [Mandatory (M)], [Dropdown selection], [Required for all import, export, and transit declarations at the start of data entry.],
    [#strong[Office Name]], [Mandatory (M)], [Auto-populated (Read-only)], [Automatically displayed by the system immediately upon selecting a valid #strong[Office Code].],
    [#strong[Pre-lodged Flag]], [Conditional (C)], [Manual entry (Checkbox)], [Checked only when the declaration is submitted under the Pre-Arrival Processing procedure prior to the physical arrival of the cargo. Leave unchecked for standard post-arrival declarations.],
    [#strong[Pre-lodged Serial]], [Conditional (C)], [Dropdown selection / Auto-populated], [Applicable only when #strong[Pre-lodged Flag] is checked; identifies the pre-lodged registration series (e.g., `I` or `P`).],
    [#strong[Pre-lodged Number]], [Conditional (C)], [Auto-populated / Manual entry], [System-assigned upon initial registration of a pre-lodged declaration, or referenced when retrieving the pre-lodged record for arrival confirmation.],
    [#strong[Pre-lodged Date]], [Conditional (C)], [Auto-populated / Dropdown selection], [Populated with the date on which the pre-lodged declaration was registered (`DD/MM/YYYY`).],
    [#strong[Arrival/Departure Flag]], [Conditional (C)], [Manual entry (Checkbox)], [Checked when confirming that cargo covered by a pre-lodged declaration has physically arrived at the border/port, or when confirming actual departure/arrival as required by the regime.],
    [#strong[Arrival/Departure Date]], [Conditional (C)], [Manual entry / Dropdown selection], [Required when #strong[Arrival/Departure Flag] is checked or when the customs procedure requires the actual date of cargo arrival or departure (`DD/MM/YYYY`).],
    [#strong[Register Serial]], [Mandatory (M)], [Auto-populated (Read-only)], [System-generated upon official registration of the SAD (typically `C` for standard commercial declarations). Not editable by the declarant.],
    [#strong[Register Number]], [Mandatory (M)], [Auto-populated (Read-only)], [System-generated sequential registration number assigned per customs office and calendar year upon official SAD registration.],
    [#strong[Register Date]], [Mandatory (M)], [Auto-populated (Read-only)], [System-generated official date (`DD/MM/YYYY`) on which the SAD is registered in ASYCUDA World.],
    [#strong[Manifest Reference]], [Conditional (C)], [Manual entry / Autocomplete], [Mandatory for commercial cargo declarations where an electronic cargo manifest is registered in ASYCUDA World at the office of lodgement. May be entered at initial lodgement or upon arrival confirmation for pre-lodged declarations.],
  )]
  , kind: table
  )

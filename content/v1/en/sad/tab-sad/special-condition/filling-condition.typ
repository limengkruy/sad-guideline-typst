Both fields in #strong[13 - Special Conditions] are conditional and remain blank for standard outright import (`IM 4`) and permanent export (`EX 1`) declarations that do not involve special clearance flags or temporary suspensive regimes.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Special Condition Code]], [Optional / Conditional (C)], [Dropdown selection], [Populated only when the consignment is authorized for a specific GDCE special clearance condition configured in ASYCUDA World (e.g., special priority or facilitated processing code). Leave blank (`""`) for standard declarations.],
    [#strong[Return / Re-export Date]], [Conditional (C)], [Manual entry / Dropdown selection], [#strong[Mandatory (M)] for Temporary Admission (`IM 5`) and Temporary Export (`EX 2`) declarations where GDCE sets a statutory or administrative deadline for re-exportation or re-importation (`DD/MM/YYYY`). Leave blank (`""`) for permanent import (`IM 4`), permanent export (`EX 1`), and warehousing (`IM 7`) declarations unless specifically instructed by GDCE.],
  )]
  , kind: table
  )

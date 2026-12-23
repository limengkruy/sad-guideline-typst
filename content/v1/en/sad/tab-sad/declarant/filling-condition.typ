In ASYCUDA World, #strong[14 - Declarant/Representative] is mandatory for every customs declaration, as no SAD can be validated or registered without a recognized declarant or licensed customs broker.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Declarant/Broker Code]], [Mandatory (M)], [Manual entry / Autocomplete], [Required for all import (`IM`), export (`EX`), and transit (`TT`) declarations. Identifies the GDCE-registered code/TIN of the licensed customs broker company or authorized self-declaring enterprise.],
    [#strong[Declarant Name & Address]], [Mandatory (M)], [Auto-populated (Read-only)], [Automatically populated from the GDCE declarant/broker master file upon entering a valid #strong[Declarant/Broker Code].],
    [#strong[Representative / ACR Type]], [Optional / Conditional (C)], [Dropdown selection], [Used when applicable to specify the declarant's accreditation status or representative type classification from the ASYCUDA World dropdown list. Leave blank (`""`) when not required.],
    [#strong[Representative / ACR Code]], [Conditional (C)], [Manual entry / Dropdown selection], [Required when #strong[Representative / ACR Type] is selected; records the specific broker accreditation or representative authorization code assigned by GDCE. Leave blank (`""`) when #strong[Representative / ACR Type] is empty.],
  )]
  , kind: table
  )

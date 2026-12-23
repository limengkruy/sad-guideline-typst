#strong[Border Mode of Transport Code] in Box #strong[25 - Mode of Transport at Border] is mandatory across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) declarations.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Border Mode of Transport Code]], [Mandatory (M)], [Dropdown selection / Manual entry], [Required for all SAD declarations. Identifies the single-digit UN/CEFACT code (`1` to `9`) corresponding to the active means of transport declared in #strong[21 - Identity and Nationality of Active Means of Transport Crossing the Border] at the border point in #strong[29 - Office of Entry/Exit].],
  )]
  , kind: table
  )

When a road vehicle or railway wagon is carried aboard a roll-on/roll-off (`Ro-Ro`) vessel or ferry across a sea or river border (#strong[piggyback transport]), #strong[Border Mode of Transport Code] must record the code of the #strong[active] means of transport providing propulsion across the border (for example, `1` for the sea vessel or `8` for the river ferry).

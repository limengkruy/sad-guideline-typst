#strong[Inland Mode of Transport Code] in Box #strong[26 - Inland Mode of Transport] is a conditional field that depends on whether customs formalities are completed at an inland customs office separate from the border office of entry or exit:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Inland Mode of Transport Code]], [Conditional (C)], [Dropdown selection / Manual entry], [Required when the customs office of arrival/departure/clearance (#strong[A - Office of Lodgement / Destination]) is an inland customs office, dry port, bonded warehouse, or Special Economic Zone (`SEZ`) distinct from the border office in #strong[29 - Office of Entry/Exit]. Optional / left blank (`null`) when clearance occurs directly at the border office of entry or exit.],
  )]
  , kind: table
  )

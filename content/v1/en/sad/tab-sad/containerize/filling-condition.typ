The completion condition for #strong[Containerized Transport Flag (Ctr.)] in Box `19 - Container (Ctr.)` applies to all import (`IM`), export (`EX`), and transit (`IM 8` / `TT`) declarations based on the physical transport packaging of the consignment.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Containerized Transport Flag (Ctr.)]], [Mandatory (M)], [Manual entry (Checkbox)], [Must be checked (`true` / `1`) whenever the declared goods are transported in ISO freight containers (including both Full Container Load `FCL` and Less than Container Load `LCL` consolidated shipments). Must be left unchecked (`false` / `0`) when goods are transported as non-containerized cargo (e.g., airfreight shipments, bulk liquid/grain, break-bulk cargo, driven vehicles, or loose non-containerized road trucks).],
  )]
  , kind: table
  )

Checking #strong[Containerized Transport Flag (Ctr.)] dynamically changes the conditional requirements of other SAD components: it makes container number entry in `Box 31 - Packages and Description of Goods` and full container record entry in the #strong[Containers] tab (`SAD - Containers`) mandatory before the declaration can be registered.

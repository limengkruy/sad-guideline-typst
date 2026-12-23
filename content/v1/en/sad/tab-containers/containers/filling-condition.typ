== General Rule
The #strong[SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)] section is #strong[strictly mandatory] whenever #strong[SAD Box 19 (`Containerized Indicator`)] is set to #strong[`1` (Containerized)]. Conversely, if the goods are transported as break-bulk, loose air cargo, bulk liquid/grain, or non-containerized road truck cargo (#strong[SAD Box 19 = `0`]), the #strong[Containers Tab] is not required and remains inactive.

#divider()

== Field-by-Field Filling Conditions
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Field Title (EN)], [Condition], [Operational Rule],),
    table.hline(),
    [#strong[Customs Office Code]], [#strong[System Auto-Populated]], [Populated automatically from #strong[SAD Box A].],
    [#strong[Customs Office Name]], [#strong[System Auto-Populated]], [Populated automatically from the GDCE office reference table.],
    [#strong[Model of Declaration]], [#strong[System Auto-Populated]], [Populated automatically from #strong[SAD Box 1 (Sub-box 1)].],
    [#strong[General Regime]], [#strong[System Auto-Populated]], [Populated automatically from #strong[SAD Box 1 (Sub-box 2)].],
    [#strong[Registration Year]], [#strong[System-Generated]], [Populated upon official SAD registration (`YYYY`).],
    [#strong[Registration Serial]], [#strong[System-Generated]], [Populated with `C` upon official SAD registration.],
    [#strong[Registration Number]], [#strong[System-Generated]], [Sequential registration number (`C-Number`) assigned by the server.],
    [#strong[Registration Date]], [#strong[System-Generated]], [Server date (`DD/MM/YYYY`) of SAD registration.],
    [#strong[Declarant Reference Year]], [#strong[System Auto-Populated]], [Populated from #strong[SAD Box 7].],
    [#strong[Declarant Reference Number]], [#strong[System Auto-Populated]], [Populated from #strong[SAD Box 7].],
    [#strong[Assessment Year]], [#strong[System-Generated]], [Populated upon tax assessment (`YYYY`).],
    [#strong[Assessment Serial]], [#strong[System-Generated]], [Populated with `A` upon tax assessment.],
    [#strong[Assessment Number]], [#strong[System-Generated]], [Sequential assessment number (`A-Number`) assigned upon liquidation.],
    [#strong[Post Entry Amendment Number]], [#strong[System-Generated]], [Defaults to `0` (increments to `1`, `2`, … for Post-Entry amendments).],
    [#strong[Assessment Date]], [#strong[System-Generated]], [Server date (`DD/MM/YYYY`) of tax assessment.],
    [#strong[Number of Items]], [#strong[System-Calculated]], [Populated from #strong[SAD Box 5].],
    [#strong[Declarant Code]], [#strong[System Auto-Populated]], [Populated from #strong[SAD Box 14].],
    [#strong[Declarant Name]], [#strong[System Auto-Populated]], [Populated from #strong[SAD Box 14].],
    [#strong[Item Number]], [#strong[Mandatory (when Box 19 = `1`)]], [Enter the item sequence number (`1`, `2`, …) loaded in this container, or `0` if multiple items share the same container.],
    [#strong[Container Identification Number]], [#strong[Mandatory (when Box 19 = `1`)]], [Enter the 11-character ISO 6346 container number exactly as shown on the Bill of Lading (`B/L`) and e-Manifest.],
    [#strong[Number of Packages in Container]], [#strong[Mandatory (when Box 19 = `1`)]], [Enter the integer count of packages loaded inside this container.],
    [#strong[Package Type Code]], [#strong[Mandatory (when Box 19 = `1`)]], [Select the UN/ECE Rec 21 package code (`CT`, `PK`, `PL`, `BG`, etc.) matching #strong[SAD Box 31].],
    [#strong[Container Size & Type Code]], [#strong[Mandatory (when Box 19 = `1`)]], [Select the ISO container size/type code (`20GP`, `40GP`, `40HC`, `40RF`, etc.) from the reference list.],
    [#strong[Container Load Indicator (FCL/LCL)]], [#strong[Mandatory (when Box 19 = `1`)]], [Select the container load status (`FCL` / `LCL` or `1/1` / `1/2`).],
    [#strong[Container Cargo Description]], [#strong[Mandatory (when Box 19 = `1`)]], [Enter a concise description of the cargo stuffed in this container.],
    [#strong[Container Tare Weight (kg)]], [#strong[Mandatory (when Box 19 = `1`)]], [Enter the empty container tare weight in kilograms (from the container CSC plate or B/L).],
    [#strong[Container Gross Weight (kg)]], [#strong[Mandatory (when Box 19 = `1`)]], [Enter the total gross weight (`Tare Weight + Cargo Gross Weight`) or cargo gross weight in kilograms per port manifest convention.],
    [#strong[Declared Containers Grid]], [#strong[Mandatory (System Grid)]], [Must contain at least 1 valid container row whenever #strong[SAD Box 19 = `1`].],
  )]
  , kind: table
  )

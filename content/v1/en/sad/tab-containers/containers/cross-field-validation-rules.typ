The ASYCUDA World system enforces strict cross-field and cross-tab validation between the #strong[SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)] section, the #strong[Main SAD Tab (`tab-sad`)], the #strong[Assessment Notice Tab (`tab-assessment-notice`)], and the #strong[Electronic Cargo Manifest (`e-Manifest`)]:

#divider()

== 1. Cross-Tab Validation with Main SAD Boxes
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Cross-Checked Fields], [Validation Logic],),
    table.hline(),
    [#strong[CNT-CF-01]], [#strong[Declared Containers Grid] vs. #strong[SAD Box 19 (`Containerized Indicator`)]], [\- If #strong[SAD Box 19 = `1`], the #strong[Declared Containers Grid] MUST contain at least 1 valid container entry. ASYCUDA World will block SAD registration if the grid is empty. #linebreak()- If #strong[SAD Box 19 = `0`], the #strong[Declared Containers Grid] must remain empty.],
    [#strong[CNT-CF-02]], [#strong[Number of Packages in Container] (Sum across Grid) vs. #strong[SAD Box 6 (`Total Packages`)]], [The sum of #strong[Number of Packages in Container] across all rows in the #strong[Declared Containers Grid] must equal #strong[SAD Box 6 (`Total Packages`)] and the sum of packages across all items in #strong[SAD Box 31]: $ sum_(i = 1)^n upright("Number of Packages in Container")_i = upright("SAD Box 6 (Total Packages)") $],
    [#strong[CNT-CF-03]], [#strong[Container Identification Number] & #strong[Package Type Code] vs. #strong[SAD Box 31 (`Packages and Description of Goods`)]], [Every #strong[Container Identification Number] entered in the #strong[Containers Tab] automatically populates (or is cross-checked against) the `Container No(s).` sub-fields of #strong[SAD Box 31], and the #strong[Package Type Code] (`CT`, `PK`, `PL`, `BG`) must match the package type declared for the corresponding #strong[Item Number] in #strong[SAD Box 31].],
    [#strong[CNT-CF-04]], [#strong[Container Gross Weight (kg)] & #strong[Container Tare Weight (kg)] vs. #strong[SAD Box 35 (`Gross Mass (Kg)`)]], [For every container row, #strong[Container Gross Weight (kg)] must exceed #strong[Container Tare Weight (kg)], and the net cargo gross mass across all containers ($sum\(upright("Container Gross Weight") - upright("Container Tare Weight")\)$ or manifest cargo gross weight) must reconcile with the total #strong[Gross Mass (Kg)] declared across all items in #strong[SAD Box 35].],
    [#strong[CNT-CF-05]], [#strong[Item Number] vs. #strong[Number of Items] (#strong[SAD Box 5])], [The #strong[Item Number] in each container row must be either `0` (consolidated across multiple items) or a valid integer $1 lt.eq upright("Item Number") lt.eq upright("Number of Items")$.],
  )]
  , kind: table
  )

#divider()

== 2. Cross-Module Validation with e-Manifest, Assessment Notice & Gate Control
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Cross-Checked Module], [Validation Logic],),
    table.hline(),
    [#strong[CNT-CF-06]], [#strong[Electronic Cargo Manifest (`e-Manifest` Bill of Lading)]], [When a Bill of Lading (`B/L`) is linked in #strong[SAD Box 40 (`Summary Declaration / Previous Document`)], ASYCUDA World reconciles each #strong[Container Identification Number], #strong[Container Size & Type Code], and #strong[Number of Packages in Container] against the carrier's manifest line before writing off the manifest (`tab-write-off`).],
    [#strong[CNT-CF-07]], [#strong[Assessment Notice (`Declaration Global Taxes Grid` --- `SCF`)]], [The count and #strong[Container Size & Type Code] (`20'` vs. `40'`/`45'`) of unique containers in the #strong[Declared Containers Grid] are used by the taxation engine to calculate the #strong[Container Scanning Fee (`SCF`)] under Prakas No. 452 MEF.GDCE (`80,000 KHR` per 20-foot container and `128,000 KHR` per 40-foot/45-foot container).],
    [#strong[CNT-CF-08]], [#strong[Selectivity Control & Terminal Gate Pass (`Exit Note`)]], [At #strong[Sihanoukville Autonomous Port (`KHKOS`)] and #strong[Phnom Penh Autonomous Port (`KHPAP`)], the terminal gate system verifies that each physical container's #strong[Container Identification Number] matches an assessed, paid, and released container in the #strong[Declared Containers Grid] before permitting gate-out.],
  )]
  , kind: table
  )

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Deferred / Prepayment Account Reference]], [#strong[Conditional / Optional]], [#strong[Required] only when the declarant or importer/exporter elects to settle assessed duties, taxes, and fees by debiting an active GDCE #strong[Prepayment Account] or an authorized #strong[Deferred Payment Credit Account]. #strong[Left blank (`""`)] when duties and taxes are paid per declaration via standard direct Electronic Payment (`e-Payment` / commercial bank settlement) or when all taxes are `0` / exempted (`MP = "0"`).],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[Standard Per-Declaration Electronic Payment (`e-Payment` / Bank Counter Settlement):]
  - For the majority of import and export declarations where the trader pays the Assessment Notice directly via GDCE's `e-Payment` portal (partner commercial banks such as ABA, ACLEDA, Canadia, FTB, J Trust Royal, Sathapana, Vattanac), leave #strong[Deferred / Prepayment Account Reference] blank `""`.
+ #strong[Settlement via a Registered GDCE Prepayment Account:]
  - When the importer or customs broker maintains a funded #strong[Prepayment Account] in ASYCUDA World to automatically deduct duties, taxes, or customs processing fees upon assessment, enter the registered prepayment account code in #strong[Deferred / Prepayment Account Reference] (e.g., `PRE-KH00124588`).
+ #strong[Settlement via an Authorized Deferred Payment / Credit Account (AEO / Best Trader):]
  - When an Authorized Economic Operator (AEO) or Best Trader holds a formal GDCE authorization and standing bank guarantee for deferred duty payment, enter the assigned credit account code in #strong[Deferred / Prepayment Account Reference] (e.g., `DEF-AEO-2025-012`).

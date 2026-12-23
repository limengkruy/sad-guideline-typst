This reference guide explains the four #strong[Assigned Selectivity Lane Color] codes used in Cambodia's ASYCUDAWorld risk management system, standard #strong[Selectivity Control Log] status codes, and common #strong[Re-routing Justification] categories.

#divider()

== 1. Assigned Selectivity Lane Color Codes (`Assigned Selectivity Lane Color`)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Lane Color Code], [Lane Name (EN / KH)], [Customs Control Procedure], [Release & Audit Mechanism],),
    table.hline(),
    [`GREEN`], [#strong[Green Lane] (`ខ្សែបៃតង`)], [#strong[Immediate Release (No Pre-Clearance Check):] The declaration passes automated risk screening without requiring documentary review or physical cargo examination.], [#strong[Assessment Number (`A`)] is generated immediately upon registration. Cargo is released upon tax payment.],
    [`BLUE`], [#strong[Blue Lane] (`ខ្សែខៀវ`)], [#strong[Immediate Release + Post-Clearance Audit (`PCA`):] Facilitated border/port clearance identical to the Green Lane at the time of importation, but flagged for subsequent post-clearance documentary and accounting audit.], [#strong[Assessment Number (`A`)] is generated immediately. The declaration file is routed to the GDCE Post-Clearance Audit queue.],
    [`YELLOW`], [#strong[Yellow Lane] (`ខ្សែលឿង`)], [#strong[Documentary Check:] A Customs Verification Officer reviews the SAD, Valuation Note, Commercial Invoice, Packing List, Transport Document, Certificate of Origin (`C/O`), and NSW Permits via the #strong[Attached Document] and #strong[Scanned Document] tabs.], [Re-routed to `GREEN` (generating Assessment Number `A`) once documentary check is conform, or escalated to `RED` if physical inspection is required.],
    [`RED`], [#strong[Red Lane] (`ខ្សែក្រហម`)], [#strong[Documentary Check + Physical Inspection / X-Ray (`NII`):] Full documentary verification combined with physical cargo examination and/or Non-Intrusive X-Ray container scanning at the port/border inspection bay.], [Re-routed to `GREEN` (generating Assessment Number `A`) after the inspection officer records conform findings (or after any reassessment/penalty is settled).],
  )]
  , kind: table
  )

#divider()

== 2. Standard Re-routing Transitions and Justifications (`Re-routing Justification`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Transition Path], [Operational Scenario], [Typical Standard Justification Text],),
    table.hline(),
    [`YELLOW → GREEN`], [Documentary check completed; invoice, HS classification, valuation, C/O, and permits verified as compliant.], [`DOCUMENTARY VERIFICATION CONFORM - INVOICE, PACKING LIST, B/L AND E-FORM D VERIFIED.`],
    [`YELLOW → GREEN` (After Reassessment)], [Documentary check identified a valuation or HS classification adjustment; declaration amended via CVDS/Valuation Note and accepted.], [`RE-ROUTED TO GREEN AFTER VALUATION ADJUSTMENT PER CVDS RULING AND SUPPLEMENTARY DUTY ACCEPTANCE.`],
    [`YELLOW → RED`], [Documentary review revealed anomalies (e.g., inconsistent weights, vague description, or suspected undeclared goods) requiring physical examination.], [`ESCALATED TO RED LANE FOR PHYSICAL INSPECTION DUE TO WEIGHT/DESCRIPTION DISCREPANCY ON PACKING LIST.`],
    [`RED → GREEN`], [Physical inspection and/or X-ray scanning completed; cargo matches declared description, quantity, HS code, and VIN/container numbers.], [`PHYSICAL AND NII X-RAY INSPECTION CONFORM - CONTAINER SEALS AND CARGO QUANTITY VERIFIED.`],
    [`GREEN / BLUE → YELLOW / RED`], [Intelligence alert or supervisory intervention prior to gate exit requires documentary or physical check.], [`MANUAL INTERVENTION BY CUSTOMS CHIEF BASED ON RISK INTELLIGENCE ALERT.`],
  )]
  , kind: table
  )

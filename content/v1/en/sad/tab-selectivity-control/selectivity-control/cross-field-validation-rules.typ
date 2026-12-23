ASYCUDAWorld enforces strict workflow and cross-field controls between the #strong[SAD - Selectivity Control] tab, the #strong[Assessment Notice], #strong[Box D (Control by Office of Destination / Customs Release)], and the supporting document tabs.

#divider()

== 1. Workflow Gating & Assessment Synchronization Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[SEL-01]], [#strong[Assigned Selectivity Lane Color] ↔ #strong[Registration Number (`C`)]], [Selectivity routing is triggered only after the SAD passes all header, item, valuation, tax, and attached-document validations and receives an official #strong[Registration Number (`C`)] and #strong[Registration Date].],
    [#strong[SEL-02]], [#strong[Assigned Selectivity Lane Color] (`YELLOW` / `RED`) ↔ #strong[Assessment Number (`A`)]], [While #strong[Assigned Selectivity Lane Color] remains `YELLOW` or `RED`, ASYCUDAWorld blocks final duty assessment (`Assessment Number` is not generated) and blocks issuance of a Cargo Release / Exit Note.],
    [#strong[SEL-03]], [#strong[Re-routing Justification] & #strong[Selectivity Control Log & Findings Grid] ↔ Lane Transition (`YELLOW`/`RED` → `GREEN`)], [An authorized Customs Officer cannot re-route a `YELLOW` or `RED` declaration to `GREEN` unless #strong[Re-routing Justification] is populated and the inspection findings are recorded in #strong[Selectivity Control Log & Findings Grid].],
    [#strong[SEL-04]], [Re-routing to `GREEN` ↔ #strong[Tab Assessment Notice]], [Immediately upon re-routing a declaration from `YELLOW` or `RED` to `GREEN`, ASYCUDAWorld generates the #strong[Assessment Year], #strong[Assessment Serial (`A`)], #strong[Assessment Number], and #strong[Assessment Date], and populates the #strong[Assessment Notice] tab for payment.],
  )]
  , kind: table
  )

#divider()

== 2. Risk Profile Triggers Across SAD Boxes
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related SAD Boxes], [Selectivity Routing Relationship],),
    table.hline(),
    [#strong[SEL-05]], [#strong[Box 8 (Importer TIN)] ↔ #strong[BTIG / AEO Status]], [Importers holding active #strong[Best Trader Incentive Group (BTIG)] or #strong[Authorized Economic Operator (AEO)] status in the GDCE Risk Management database receive preferential #strong[Green (`GREEN`)] or #strong[Blue (`BLUE`)] lane routing unless a specific high-priority regulatory or random check rule applies.],
    [#strong[SEL-06]], [#strong[Box 33 (HS Code)], #strong[Box 36 (Preference)], #strong[Box 37 (CPC)] ↔ #strong[Yellow / Red Lane]], [Declarations claiming preferential tariff treatment (`Box 36`), QIP/special tax exemptions (`Box 37`), or declaring restricted/high-duty commodities (`Box 33`, such as vehicles in `tab-vehicles` or excisable goods) are cross-checked against targeted documentary (`YELLOW`) or physical (`RED`) risk rules.],
    [#strong[SEL-07]], [#strong[Containers Tab (`tab-containers`)] & #strong[Box 31] ↔ #strong[Red Lane NII / Seal Check]], [For containerized shipments routed to `RED`, the examining officer verifies the physical container numbers and customs/carrier seals against the #strong[Containers] tab and records the verification in #strong[Selectivity Control Log & Findings Grid] and #strong[Box D].],
  )]
  , kind: table
  )

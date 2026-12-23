Box 35 (#strong[35 - Gross Mass (kg)]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system records the total gross weight in kilograms (`kg`) of the goods declared under each individual item line, including all immediate packaging and outer transport packing materials, but excluding the tare weight of the transport equipment or shipping container.

=== Sub-fields Overview
+ #strong[Gross Mass (kg)] (`number`):
  - A positive numeric value (in kilograms, up to 3 decimal places) representing the combined weight of the goods themselves (net weight) plus all boxes, cartons, drums, pallets, crates, and wrapping materials allocated to that specific item line.

=== Purpose and Operational Role
- #strong[Electronic Cargo Manifest Write-Off:] ASYCUDA World reconciles the sum of #strong[Gross Mass (kg)] across all item lines on the SAD against the total gross weight declared on the Bill of Lading (B/L), Air Waybill (AWB), or Road Cargo Manifest in the Manifest Write-Off module (`tab-write-off`).
- #strong[Freight Apportionment on the Valuation Note (`tab-valuation-note`):] When external international freight or inland transport costs are apportioned across multiple items by weight on the Valuation Note, ASYCUDA World uses #strong[Gross Mass (kg)] in Box 35 as the mathematical allocation basis.
- #strong[Physical Inspection & Weighbridge Verification:] Customs officers at border checkpoints, seaports, and dry ports compare the declared #strong[Gross Mass (kg)] (plus container/truck tare weight) against official weighbridge tickets to detect undeclared cargo or weight discrepancies.

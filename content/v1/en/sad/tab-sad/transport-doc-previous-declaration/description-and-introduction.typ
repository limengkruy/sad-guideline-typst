Box 40 (#strong[40 - Transport Document / Previous Declaration]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system establishes the mandatory electronic link between each declared item line and either:

+ The #strong[Summary Declaration / Cargo Manifest Transport Document] (Bill of Lading `B/L`, Air Waybill `AWB`, Sea Waybill, or Road Consignment Note) for direct arrivals and departures; #strong[or]
+ The #strong[Previous Customs Declaration Registration Number] when the goods are being cleared out of or discharged from a prior customs suspense regime (such as Customs Bonded Warehousing `IM 7`, Temporary Admission `IM 5`, or Inward Processing).

=== Sub-fields Overview
+ #strong[Transport Document / Previous Declaration No.] (`text`):
  - The unique reference number of the Bill of Lading (`B/L`), Air Waybill (`AWB`), or Road Cargo Manifest waybill registered in the ASYCUDA World Cargo Manifest module, #strong[or] the registration number of the preceding SAD (e.g., `KHSHV 2025 I 14520`) under which the goods were previously placed.
+ #strong[Transport Document Issue Date] (`text`):
  - The issuance date (`DD/MM/YYYY`) of the referenced transport document or previous customs declaration.
+ #strong[Split / Line Indicator (S/L)] (`text`):
  - The manifest split sequence indicator or item line number (`1`, `2`, `S1`, etc.) used when a single transport document is cleared in partial/split consignments or when writing off a specific item line of a multi-item previous SAD.

=== Purpose and Operational Role
- #strong[Automated Manifest Write-Off (`tab-write-off`):] Automatically deducts the declared packages (Box 31) and gross weight (Box 35) from the electronic Cargo Manifest waybill, preventing unauthorized release or duplicate clearance of the same Bill of Lading.
- #strong[Suspense Regime Stock Accounting:] Tracks inventory balances in Customs Bonded Warehouses (`IM 7` $arrow.r$ `IM 4` / `EX 3`) and Temporary Admission dossiers (`IM 5` $arrow.r$ `EX 3` / `IM 4`), ensuring every kilogram and unit placed under a suspense regime is legally accounted for.

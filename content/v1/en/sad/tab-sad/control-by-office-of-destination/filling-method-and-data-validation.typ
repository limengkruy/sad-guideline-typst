== Step-by-Step Official Control Workflow
=== Destination Control Result & Clearance Stamp
+ #strong[At the Customs Office of Destination (for Transit `8000`)]:
  - The destination customs officer inspects the arriving vehicle/container, verifies that the mechanical seals or `E-Lock` match the serials recorded at departure, confirms that all packages/containers are intact, and records the acquittal finding (e.g., `"ARRIVAL VERIFIED - SEALS INTACT - CONFORM - TRANSIT ACQUITTED"`).
  - If any seal is broken, tampered with, or packages are short/excess, the officer records a `"NON-CONFORM / DISCREPANCY"` report to block guarantee release and initiate customs enforcement.
+ #strong[For Import / Export Physical Inspection (`IM` / `EX`)]:
  - Following X-ray scanning and/or physical opening of packages at the inspection bay, the examining officer enters the examination findings in the #strong[Selectivity Control] tab, which populates `Destination Control Result & Clearance Stamp` (e.g., `"PHYSICAL EXAMINATION CONFORM TO DECLARATION - RELEASE AUTHORIZED"`).

=== Number of Affixed Customs Seals
+ Enter the exact integer count of customs seals affixed to the containers or trucks (e.g., `1` for a single container sealed with one GDCE bolt seal, or `2` for two containers). Enter `0` if no customs seals are applied.

=== Seals Identification Numbers
+ Enter the exact alphanumeric serial numbers stamped on the GDCE customs seals or GPS `E-Lock` units (e.g., `"GDCE-SL-904112"` or `"ELOCK-KH-00218, GDCE-SL-904112"`). Leave `""` if `Number of Affixed Customs Seals` is `0`.

=== Transit Time Limit
+ For transit declarations (`8000`), record the authorized deadline date (`DD/MM/YYYY`) by which the transit journey must be completed at the Office of Destination (e.g., `"24/10/2026"`). Leave `""` for non-transit regimes.

=== Customs Inspecting Officer Name
+ System-populated or entered by the authorized customs officer with their full name and officer badge/ID code (e.g., `"CHEA SOPHEAK (GDCE EXAMINER ID #1084)"`).

#divider()

== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field], [System Validation Check], [Error / Enforcement Behavior],),
    table.hline(),
    [#strong[`Number of Affixed Customs Seals` vs. `Seals Identification Numbers`]], [If `Number of Affixed Customs Seals > 0`, `Seals Identification Numbers` must be non-empty. Conversely, if `Number of Affixed Customs Seals == 0`, `Seals Identification Numbers` should be `""`.], [Prevents inconsistent seal records on transit and export SADs.],
    [#strong[`Transit Time Limit`]], [On transit SADs (`8000`), arrival after `Transit Time Limit` triggers an overdue transit alert requiring written justification and supervisor review.], [Flags late transit arrival in the ASYCUDA World Transit Module.],
    [#strong[Role-Based Access Control (`RBAC`)]], [Write access to Box D / Selectivity Control is restricted in ASYCUDA World to authenticated GDCE customs officer profiles.], [Declarant/broker user accounts have read-only access to Box D.],
  )]
  , kind: table
  )

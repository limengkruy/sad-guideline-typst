The #strong[SAD - Selectivity Control] tab is primarily a #strong[system-generated and customs-officer-controlled] workspace. Customs declarants and brokers view this tab to check the #strong[Assigned Selectivity Lane Color], inspection instructions, and officer query/release status, while authorized GDCE officers complete #strong[Re-routing Justification] and #strong[Selectivity Control Log & Findings Grid] during clearance operations.

#divider()

== Summary Condition Matrix
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element], [Declarant / Customs Broker Role], [Customs Officer / Risk Management Role], [System Behavior],),
    table.hline(),
    [#strong[Customs Office Code, Customs Office Name, Model of Declaration, General Regime]], [#strong[Read-Only]], [#strong[Read-Only]], [Auto-populated from Box A & Box 1],
    [#strong[Registration Year, Registration Serial, Registration Number, Registration Date]], [#strong[Read-Only]], [#strong[Read-Only]], [System-generated upon SAD Registration],
    [#strong[Declarant Reference Year, Declarant Reference Number]], [#strong[Read-Only]], [#strong[Read-Only]], [Synchronized from Box 7],
    [#strong[Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, Assessment Date]], [#strong[Read-Only]], [#strong[Read-Only]], [System-generated upon Assessment (`A` number)],
    [#strong[Number of Items, Declarant Code, Declarant Name]], [#strong[Read-Only]], [#strong[Read-Only]], [Synchronized from Box 5 & Box 14],
    [#strong[Assigned Selectivity Lane Color]], [#strong[Read-Only] (View assigned lane)], [#strong[Conditional] --- Updated via authorized Re-routing action], [Initially assigned by ASYCUDAWorld Selectivity Engine upon Registration],
    [#strong[Re-routing Justification]], [#strong[Read-Only]], [#strong[Mandatory when Re-routing] (`YELLOW → GREEN`, `RED → GREEN`, `YELLOW → RED`, etc.)], [Blank if no re-routing occurs (`GREEN` / `BLUE` direct release)],
    [#strong[Selectivity Control Log & Findings Grid]], [#strong[Read-Only] (View inspection status & officer notes)], [#strong[Mandatory for `YELLOW` and `RED` lanes] --- Officer must record documentary/physical inspection findings before release], [Automatically logs initial selectivity rule triggers and subsequent officer actions],
  )]
  , kind: table
  )

#divider()

== Detailed Condition Rules by Selectivity Lane
=== 1. Green Lane (`GREEN`) and Blue Lane (`BLUE`)
- #strong[Initial Assignment:] Assigned automatically upon registration when no high/medium risk criteria are triggered (frequently applicable to #strong[Best Trader Incentive Group - BTIG] and #strong[Authorized Economic Operator - AEO] members, or low-risk outright exports).
- #strong[Assessment & Release:] ASYCUDAWorld immediately generates the #strong[Assessment Number (`A`)] and #strong[Assessment Date] without requiring #strong[Re-routing Justification] (unless a supervisory customs officer manually intervenes based on intelligence).
- For #strong[Blue Lane (`BLUE`)], the declaration is released at the port/border on the same footing as Green Lane, but is automatically flagged in the #strong[Selectivity Control Log & Findings Grid] for subsequent review by the Post-Clearance Audit (`PCA`) unit.

=== 2. Yellow Lane (`YELLOW` --- Documentary Verification)
- #strong[Initial Assignment:] Assigned when documentary verification is required (e.g., preferential Certificate of Origin verification, valuation benchmark check, QIP Master List / NSW permit verification).
- #strong[Officer Action Required:] The assigned Customs Verification Officer reviews the SAD alongside the #strong[Attached Document], #strong[Scanned Document], and #strong[ASW Scanned Document] tabs.
- #strong[Re-routing Condition:]
  - If all documents and declared values/classifications are compliant (or after any required amendment/reassessment is completed), the officer records the verification result in #strong[Selectivity Control Log & Findings Grid], enters the #strong[Re-routing Justification] (e.g., `DOCUMENTARY CHECK CONFORM - E-FORM D AND INVOICE VERIFIED`), and re-routes the declaration from `YELLOW` to `GREEN` to generate the Assessment Notice.
  - If documentary discrepancies raise suspicion of misdeclaration or contraband, the officer enters the justification in #strong[Re-routing Justification] and escalates the lane from `YELLOW` to `RED`.

=== 3. Red Lane (`RED` --- Physical Inspection / NII X-Ray Scanning)
- #strong[Initial Assignment:] Assigned when high-risk profiles or random physical sampling rules are triggered.
- #strong[Officer Action Required:] The Customs Inspection Team conducts a physical cargo examination and/or Non-Intrusive Inspection (`NII` X-ray scanner check) and compares the physical goods against the SAD, Packing List, and Container Seal numbers.
- #strong[Re-routing Condition:] The examining officer must enter the detailed physical inspection report and X-ray scan reference in #strong[Selectivity Control Log & Findings Grid] and complete #strong[Re-routing Justification] before re-routing the declaration from `RED` to `GREEN` for final assessment and release.

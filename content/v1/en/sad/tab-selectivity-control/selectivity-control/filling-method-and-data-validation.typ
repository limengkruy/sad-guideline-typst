This section describes the operational workflow for viewing and completing the #strong[SAD - Selectivity Control] tab in ASYCUDAWorld for both declarants and customs officers, along with field-level validation rules.

#divider()

== Step-by-Step Operational Workflow
=== A. For Customs Declarants / Brokers
+ After registering the SAD (`Registration Serial = C`, `Registration Number` assigned), open the #strong[Selectivity Control] tab.
+ Check #strong[Assigned Selectivity Lane Color]:
  - #strong[`GREEN` or `BLUE`:] Verify that #strong[Assessment Number (`A`)] and #strong[Assessment Date] have been generated automatically. Proceed directly to e-Payment of duties/taxes and cargo release.
  - #strong[`YELLOW`:] Monitor the #strong[Selectivity Control Log & Findings Grid] for documentary verification progress or electronic queries from the assigned Verification Officer. Once the officer completes the review and re-routes the lane to `GREEN`, the #strong[Assessment Number (`A`)] is generated.
  - #strong[`RED`:] Coordinate with the terminal operator and the assigned Customs Physical Inspection / X-Ray team at the #strong[Location of Goods (`Box 30`)] to position the container(s) or cargo for inspection. Once physical inspection is completed and the officer re-routes the declaration to `GREEN`, proceed to duty payment and gate exit.

=== B. For Authorized Customs Officers (Verification & Inspection Teams)
+ Open the registered declaration assigned in the officer workload queue and navigate to the #strong[Selectivity Control] tab.
+ Review the risk criteria and inspection instructions displayed in #strong[Selectivity Control Log & Findings Grid].
+ Conduct the required documentary check (`YELLOW`) or physical/X-ray examination (`RED`).
+ Record the complete inspection findings, X-ray image reference, container seal numbers checked, and compliance conclusion in #strong[Selectivity Control Log & Findings Grid].
+ To release or escalate the declaration, enter a clear, concise official explanation in #strong[Re-routing Justification] and execute the re-routing action (`YELLOW → GREEN`, `RED → GREEN`, or `YELLOW → RED`).

#divider()

== Field-Level Data Validation Table
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Customs Office Code]], [Text], [5 uppercase alphanumeric (`[A-Z0-9]{5}`)], [Read-only; synchronized with Box A.],
    [#strong[Customs Office Name]], [Text], [Up to 50 characters], [Read-only; auto-populated from Customs Office Code.],
    [#strong[Model of Declaration]], [Text], [2 uppercase letters (`IM`, `EX`, etc.)], [Read-only; synchronized with Box 1.],
    [#strong[General Regime]], [Text], [1 digit (`1`--`9`)], [Read-only; synchronized with Box 1.],
    [#strong[Registration Year]], [Number], [4-digit year (`YYYY`)], [System-generated upon registration.],
    [#strong[Registration Serial]], [Text], [1 uppercase letter (`C`, etc.)], [System-generated upon registration.],
    [#strong[Registration Number]], [Number], [Integer `(1..999999)`], [System-generated sequential registration number.],
    [#strong[Registration Date]], [Text], [Date (`DD/MM/YYYY`)], [System-generated registration date.],
    [#strong[Declarant Reference Year]], [Number], [4-digit year (`YYYY`)], [Synchronized with Box 7.],
    [#strong[Declarant Reference Number]], [Text], [Up to 35 characters], [Synchronized with Box 7.],
    [#strong[Assessment Year]], [Number], [4-digit year (`YYYY`)], [System-generated upon assessment (`0` while pending in `YELLOW`/`RED`).],
    [#strong[Assessment Serial]], [Text], [1 uppercase letter (`A`, etc.)], [System-generated upon assessment.],
    [#strong[Assessment Number]], [Number], [Integer `(1..999999)`], [System-generated sequential assessment number.],
    [#strong[Post Entry Amendment Number]], [Number], [Integer `(0..99)`], [`0` for initial assessment; increments for post-entry amendments.],
    [#strong[Assessment Date]], [Text], [Date (`DD/MM/YYYY`)], [System-generated assessment date.],
    [#strong[Number of Items]], [Number], [Integer `(1..999)`], [Synchronized with Box 5.],
    [#strong[Re-routing Justification]], [Text], [Up to 250 characters], [Mandatory whenever a declaration is re-routed between selectivity lanes; restricted to authorized customs officer profiles.],
    [#strong[Declarant Code]], [Text], [Alphanumeric code], [Synchronized with Box 14.],
    [#strong[Declarant Name]], [Text], [Up to 70 characters], [Synchronized with Box 14.],
    [#strong[Assigned Selectivity Lane Color]], [Text], [`GREEN`, `BLUE`, `YELLOW`, or `RED`], [System-assigned upon registration; updated only through an authorized re-routing transaction.],
    [#strong[Selectivity Control Log & Findings Grid]], [List / Array], [Structured audit log entries], [Records rule code, lane assigned, officer ID, timestamp, inspection findings, and re-routing history.],
  )]
  , kind: table
  )

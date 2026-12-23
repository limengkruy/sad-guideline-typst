This section details the step-by-step method for registering supporting documents and performing license/quota write-offs in the #strong[SAD - Attached Document] tab, along with the validation rules enforced by ASYCUDAWorld.

#divider()

== Step-by-Step Filling Method
=== Step 1: Review System-Generated Mandatory Document Rows
+ After completing the main SAD Header and Item Segments (especially #strong[Box 33 Commodity Code], #strong[Box 36 Preference], and #strong[Box 37 Procedure Code]), navigate to the #strong[Attached Document] tab.
+ ASYCUDAWorld automatically pre-populates rows in the #strong[Attached Supporting Documents List] for all documents required by the tariff and procedure rules, showing their #strong[Associated Item Number], #strong[Attached Document Code], and #strong[Attached Document Type Name].

=== Step 2: Enter Document Reference Numbers and Issue Dates
+ Select each row in the #strong[Attached Supporting Documents List] (or add an additional document row using #strong[Attached Document Code]).
+ In #strong[Attached Document Reference Number], type the exact official reference printed on the document (e.g., `INV-2026-08841`, `BL-COSU63918274`, `CO-D-2026-TH-009182`).
+ In #strong[Attached Document Issue Date], enter the document's issuance date in `DD/MM/YYYY` format (must not be later than the SAD Registration Date).

=== Step 3: Complete License / Permit Write-Off Fields (When Applicable)
+ When attaching an electronic permit, license, or QIP Master List managed through ASYCUDAWorld / Cambodia National Single Window (`NSW`):
  - Enter the exact line item number from the approved license in #strong[License / Permit Line Item Number] (e.g., `1`, `2`, `3`).
  - Verify or enter the approved commodity name in #strong[License Item Description].
  - Enter the exact quantity or value to be deducted for this shipment in #strong[License Written-Off Value Amount].
  - Select or verify the unit of measurement in #strong[License Deduction Unit of Measurement] (e.g., `KGM`, `NMB`, `LTR`, `USD`) matching the unit specified on the license.
+ Confirm that the entry appears accurately in the #strong[Attached Supporting Documents List] grid and upload the corresponding PDF scan in the #strong[Scanned Document] tab.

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
    [#strong[Model of Declaration]], [Text], [2 uppercase letters (`IM`, `EX`, etc.)], [Read-only; synchronized with Box 1 (first subdivision).],
    [#strong[General Regime]], [Text], [1 digit (`1`--`9`)], [Read-only; synchronized with Box 1 (second subdivision).],
    [#strong[Registration Year]], [Number], [4-digit year (`YYYY`)], [System-generated upon registration.],
    [#strong[Registration Serial]], [Text], [1 uppercase letter (`C`, etc.)], [System-generated upon registration.],
    [#strong[Registration Number]], [Number], [Integer `(1..999999)`], [System-generated sequential registration number.],
    [#strong[Registration Date]], [Text], [Date (`DD/MM/YYYY`)], [System-generated registration date.],
    [#strong[Declarant Reference Year]], [Number], [4-digit year (`YYYY`)], [Synchronized with Box 7.],
    [#strong[Declarant Reference Number]], [Text], [Up to 35 characters], [Synchronized with Box 7.],
    [#strong[Assessment Year]], [Number], [4-digit year (`YYYY`)], [System-generated upon assessment.],
    [#strong[Assessment Serial]], [Text], [1 uppercase letter (`A`, etc.)], [System-generated upon assessment.],
    [#strong[Assessment Number]], [Number], [Integer `(1..999999)`], [System-generated sequential assessment number.],
    [#strong[Post Entry Amendment Number]], [Number], [Integer `(0..99)`], [`0` for initial assessment; increments for post-entry amendments.],
    [#strong[Assessment Date]], [Text], [Date (`DD/MM/YYYY`)], [System-generated assessment date.],
    [#strong[Number of Items]], [Number], [Integer `(1..999)`], [Synchronized with Box 5.],
    [#strong[Declarant Code]], [Text], [Alphanumeric code], [Synchronized with Box 14.],
    [#strong[Declarant Name]], [Text], [Up to 70 characters], [Synchronized with Box 14.],
    [#strong[Associated Item Number]], [Number], [Integer `(0..999)`], [`0` for general header-level attachment; `1..N` (where `N = Number of Items`) for item-specific attachment.],
    [#strong[Attached Document Code]], [Text], [3 to 6 alphanumeric characters], [Must be a valid code in the GDCE ASYCUDAWorld Attached Document Reference Table.],
    [#strong[Attached Document Type Name]], [Text], [Up to 70 characters], [Auto-populated from Attached Document Code.],
    [#strong[Attached Document Reference Number]], [Text], [Up to 35 characters], [Mandatory for every registered document row; cannot be blank or placeholder punctuation (`-`, `N/A`).],
    [#strong[Attached Document Issue Date]], [Text], [Date (`DD/MM/YYYY`)], [Mandatory; must be a valid calendar date `<= Registration Date`.],
    [#strong[License / Permit Line Item Number]], [Number], [Integer `(0..999)`], [Mandatory (`> 0`) when Attached Document Code is a quota/write-off license; must exist on the referenced license.],
    [#strong[License Item Description]], [Text], [Up to 100 characters], [Auto-populated or entered to match the license line item description.],
    [#strong[License Written-Off Value Amount]], [Number], [Decimal `(15,3)`], [Mandatory (`> 0`) for quota/write-off licenses; must not exceed the remaining unutilized balance on the license line item.],
    [#strong[License Deduction Unit of Measurement]], [Text], [Up to 5 characters], [Must match the UOM defined on the license line item (`KGM`, `NMB`, `LTR`, `USD`, etc.).],
    [#strong[Attached Supporting Documents List]], [List / Array], [Structured grid rows], [Must contain all mandatory and conditional document rows with complete reference numbers and dates.],
  )]
  , kind: table
  )

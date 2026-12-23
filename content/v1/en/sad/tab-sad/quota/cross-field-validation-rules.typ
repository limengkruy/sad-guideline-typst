When #strong[Box 39 (Quota)] is populated (or left blank), ASYCUDA World validates its consistency against several other fields in the SAD Header and Item segments.

== Key Cross-Field Validation Matrix
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related SAD Box / Section], [Related Field Title], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[Box 33 --- Commodity Code (HS)]], [`HS Commodity Code (8-digit)` & `National Precision Code 2`], [The #strong[Quota Reference Code] in Box 39 must be linked in the ASYCUDA tariff table to the exact 8-digit AHTN code (and any national precision sub-code) declared in Box 33. If the HS code is not covered by the declared quota, ASYCUDA rejects the declaration.],
    [#strong[Box 34 --- Country of Origin Code]], [`Country of Origin Code (34a)`], [For bilateral or regional FTA tariff-rate quotas (TRQs), the country of origin in Box 34a must match the eligible partner country or treaty group configured for that quota.],
    [#strong[Box 36 --- Tariff Preference]], [`Tariff Preference Code`], [When claiming an FTA tariff-rate quota, Box 36 must contain the corresponding FTA preference code (e.g., `CCFTA`, `CKFTA`, `RCEP`) that pairs with the #strong[Quota Reference Code] in Box 39.],
    [#strong[Box 37 --- Customs Procedure]], [`Extended Procedure Code (4-digit)` & `National Procedure Code (3-digit)`], [Quota write-offs in Box 39 are only valid for customs procedures that release goods into free circulation (e.g., `4000`, `4071`) or outright export (`1000`). Declaring a Box 39 quota code under suspense regimes such as `7100` (bonded warehousing) causes a procedure conflict.],
    [#strong[Box 38 --- Net Mass (kg)] & #strong[Box 41 --- Supplementary Units]], [`Net Mass (kg)` / `Supplementary Units`], [ASYCUDA World checks the unit of measurement defined for the quota in Box 39 (e.g., `KGM`, `LTR`, `NMB`, `TNE`). The quantity declared in Box 38 or Box 41 must be greater than zero and less than or equal to the remaining balance of the quota.],
    [#strong[Box 8 / Box 2 --- Importer / Exporter]], [`Importer Identification Number (TIN)` / `Exporter Identification Number (TIN)`], [If the quota in Box 39 is an enterprise-specific allocation rather than a first-come, first-served global quota, the TIN in Box 8 (import) or Box 2 (export) must match the TIN registered on the quota authorization.],
    [#strong[Box 44 / Attached Documents Tab]], [`Attached Document Code` & `Attached Document Reference`], [Any quota certificate, import license, or TRQ allocation certificate backing the #strong[Quota Reference Code] in Box 39 must also be listed and attached in the #strong[Attached Document Tab] (`tab-attached-document`).],
    [#strong[Write-Off Tab (`tab-write-off`)]], [Write-Off Ledger], [When a valid quota or quantity-controlled license is processed, the quantity deducted from the quota balance is recorded and visible in the SAD write-off audit trail upon assessment.],
  )]
  , kind: table
  )

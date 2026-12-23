#strong[Box 54 (Place and Date / Declarant Signature)] is cross-checked against the declarant, registration, and transit boxes on the SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 14 --- Declarant/Representative (`declarant-code`, `declarant-name-address`)]], [The `Declarant ASYCUDA Username` and `Authorized Declarant / Broker Signatory Name` in #strong[Box 54] must belong to an accredited employee or licensed customs broker authorized to lodge declarations under the exact `Declarant Code` in #strong[Box 14].], [#strong[Hard Security Enforcement]: ASYCUDA World's user-to-declarant mapping prevents a user from registering a SAD under a Box 14 declarant code not linked to their login profile.],
    [#strong[Box A --- Office of Clearance (`registration-date`)]], [The date in `Place and Date of Declaration` (Box 54) must align with the official SAD registration date stamped by ASYCUDA World in #strong[Box A].], [#strong[Timestamp Synchronization]: System aligns the declaration date upon registration.],
    [#strong[Box 7 --- Declarant's Reference (`reference-year`, `reference-number`)]], [The internal broker/declarant job file reference in #strong[Box 7] and the signatory details in #strong[Box 54] together identify the specific brokerage file and responsible customs declarant for Post-Clearance Audit (PCA) inspection.], [#strong[Audit Trail Linkage]: Used by GDCE auditors to trace accountability for declaration preparation.],
    [#strong[Box 50 --- Principal (Transit) (`representative-of-principal-for-transit`)]], [On a Customs Transit SAD (`IM 8` / `TR 8`), when the licensed customs broker in #strong[Box 14] also acts as the Transit Principal in #strong[Box 50], the signatory and place/date in #strong[Box 50] and #strong[Box 54] must be consistent.], [#strong[Transit Consistency Check]: Ensures unified legal responsibility across Box 14, Box 50, and Box 54.],
    [#strong[Information Page Tab (`tab-information-page`)]], [Contact and signatory details in #strong[Box 54] complement the trader/declarant communication records in the #strong[Information Page] tab for customs notifications and queries.], [#strong[Operational Communication]: Used by customs verifying and inspecting officers to reach the declarant.],
  )]
  , kind: table
  )

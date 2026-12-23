The #strong[ASYCUDA World] validation engine enforces strict consistency between #strong[Box 36 (Tariff Preference)] and related item-level and document-level boxes on the SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 34 --- Country of Origin Code (`country-code`)]], [The ISO 2-letter Country of Origin in Box 34 must be a contracting party to the FTA specified in Box 36 (e.g., `ATIGA` requires an ASEAN member state such as `TH`, `VN`, `MY`, `ID`, `SG`\; `CCFTA` requires `CN`\; `CKFTA` requires `KR`\; `RCEP` requires an RCEP party).], [#strong[Hard Error]: ASYCUDA World rejects the SAD if Box 34 declares a non-party country (e.g., `US` or `DE`) while Box 36 claims `ATIGA`, `ACFTA`, or `RCEP`.],
    [#strong[Box 33 --- Commodity Code (HS) (`hs-code`)]], [The 8-digit AHTN tariff code in Box 33 must match the HS code stated on the Certificate of Origin (at the 6-digit HS or 8-digit AHTN level) and must be eligible for preferential duty under the selected FTA schedule.], [#strong[System / Officer Check]: Discrepancy between the SAD HS code and the C/O HS code triggers a query or rejection of the preferential claim during documentary verification.],
    [#strong[Box 44 / Attached Document Tab]], [Whenever a preferential code is entered in Box 36, the corresponding Certificate of Origin document code (e.g., Form D, Form E, Form RCEP, Form CCFTA, Form AK) and certificate reference number, issue date, and issuing authority must be declared in the #strong[Attached Document] tab and linked to the item line.], [#strong[Hard Error / Selectivity Trigger]: Missing C/O attachment reference blocks registration or forces Red/Yellow channel documentary inspection.],
    [#strong[ASW / CNSW e-C/O Verification]], [For electronic Certificates of Origin (such as ASEAN Single Window e-Form D under `ATIGA` or electronic C/O data exchange under `ACFTA` / `CCFTA`), ASYCUDA World cross-checks the declared C/O number, HS code, Country of Origin, and item quantity/weight against the electronic C/O message received via the Cambodia National Single Window (CNSW).], [#strong[Automated Match Check]: Mismatches in e-C/O reference number, F.O.B. value, or gross/net weight generate an automated discrepancy alert for the verifying customs officer.],
    [#strong[Box 37 --- Customs Procedure (`extend-procedure-code`)]], [Preferential tariff claims in Box 36 are primarily applicable to import-for-home-consumption regimes (`4000`, `4071`, etc.) where customs duty (`CD`) is assessed in #strong[Box 47].], [#strong[Conditional Check]: Ensure the procedure code in Box 37 is compatible with preferential duty assessment.],
    [#strong[Box 15 & Box 40 --- Direct Consignment Rule]], [If the country of dispatch/export (#strong[Box 15]) or transport route (#strong[Box 40] B/L routing) indicates transshipment through a non-party third country, a Through Bill of Lading and/or Certificate of Non-Manipulation issued by the transit customs authority must be attached.], [#strong[Audit Verification]: Failure to prove direct consignment (or unaltered transit under customs control) invalidates the Box 36 tariff preference claim.],
  )]
  , kind: table
  )

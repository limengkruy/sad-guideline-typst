#strong[Box 44 (Additional Info / Documents Produced / Certificates)] is tightly synchronized with multiple SAD boxes and auxiliary tabs in #strong[ASYCUDA World]:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Attached Document Tab (`tab-attached-document`) & Scanned Document Tab (`tab-scanned-document`)]], [Every `Attached Document Code` and `License / Permit Reference Number` declared for an item in Box 44 must be listed in the #strong[Attached Document] tab (with document reference number, issuing authority, and issue date) and have its PDF scan uploaded in the #strong[Scanned Document] (or #strong[ASW Scanned Document]) tab.], [#strong[Hard System Synchronization]: ASYCUDA World automatically links item-level Box 44 document codes with the #strong[Attached Document] tab and blocks registration if required attachments are missing.],
    [#strong[Write Off Tab (`tab-write-off`)]], [Whenever `License / Permit Reference Number`, `Deducted Value from License`, and `Deducted Quantity from License` are populated in Box 44, ASYCUDA World populates and validates the real-time quota deduction in the #strong[Write Off] tab against the CNSW LPCO or CDC QIP Master List ledger.], [#strong[Automated Quota Write-Off]: Blocks SAD registration if the license balance is exhausted or if the declared quantity/value conflicts with Box 38 / Box 41 / Box 42.],
    [#strong[Box 33 --- Commodity Code (HS) (`hs-code`)]], [If the 8-digit AHTN code in Box 33 is flagged in the Cambodia Customs Tariff as a restricted item under #strong[Sub-Decree No. 370 ANKr.BK] (requiring SPS, FDA, industrial, telecom, or environmental permits), Box 44 / Attached Documents must contain the corresponding OGA permit code and CNSW reference number.], [#strong[Hard Regulatory Block]: ASYCUDA World prevents registration of restricted HS codes without the mandatory permit code in Box 44.],
    [#strong[Box 36 --- Tariff Preference (`preference-code`)]], [Whenever an FTA preference code (`ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`, `AKFTA`, etc.) is claimed in Box 36, Box 44 / Attached Documents must include the corresponding Certificate of Origin document code and reference number.], [#strong[Hard Error]: Missing C/O attachment when Box 36 is non-empty causes immediate validation rejection.],
    [#strong[Box 37 --- Customs Procedure (`national-procedure-code`)]], [Whenever a national duty relief/exemption code (`030`, `032` for QIP Master List, `001` for diplomatic relief, `010`/`020` for grant aid) is declared in Box 37, Box 44 must contain the corresponding exemption authorization / Master List reference.], [#strong[Hard Error]: System rejects exemption CPCs in Box 37 if the mandatory exemption certificate/Master List is not linked in Box 44.],
    [#strong[Box 8 / Box 2 --- Importer / Exporter TIN]], [An electronic CNSW license or QIP Master List referenced in `License / Permit Reference Number` must belong to the exact Taxpayer Identification Number (TIN) declared in #strong[Box 8] (for imports) or #strong[Box 2] (for exports).], [#strong[Hard Error]: Licenses cannot be borrowed or shared across different TINs.],
  )]
  , kind: table
  )

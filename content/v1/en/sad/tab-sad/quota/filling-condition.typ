== When Box 39 Must Be Completed vs. Left Blank
Whether #strong[Box 39 (Quota)] is required, conditional, or left blank depends on the tariff treatment, commodity classification, and customs procedure declared for the specific item line.

=== Quota Reference Code
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Declaration Scenario], [Filling Status], [Condition and Operational Requirement],),
    table.hline(),
    [#strong[Standard MFN Import or Outright Export (`IM 4` / `EX 1` without Quota)]], [#strong[Leave Blank (`""`)]], [Most commercial imports and exports in Cambodia are not subject to a tariff-rate quota or quantitative ceiling managed via Box 39. In these standard cases, the field must remain empty.],
    [#strong[Import Claiming a Tariff-Rate Quota (TRQ) under a Bilateral or Regional FTA]], [#strong[Conditional (Mandatory if TRQ claimed)]], [Required when the commodity (`Box 33`) qualifies for an in-quota preferential tariff rate under a bilateral FTA (such as CCFTA or CKFTA) or WTO/regional TRQ schedule and a Preferential Tariff Code is declared in `Box 36`.],
    [#strong[Import or Export Subject to an Enterprise-Specific Annual Quota managed in ASYCUDA World]], [#strong[Conditional (Mandatory if applicable)]], [Required when GDCE has configured a quota ledger code in ASYCUDA World for a regulated commodity (e.g., annual enterprise quota for controlled substances, specific petroleum/chemical allocations, or tariff-quota agricultural commodities).],
    [#strong[Import Under QIP Master List (`Box 37 = 4000 032`) Managed via Box 44 / Write-Off Tab]], [#strong[Usually Blank (`""`) or Specific Quota Code if Assigned]], [Qualified Investment Project (QIP) Master List quantity write-offs are primarily managed through the #strong[Write-Off Tab] (`tab-write-off`) and Box 44 attached documents (`CNSW` Master List permit). Leave Box 39 blank unless GDCE specifically assigns a Box 39 quota reference code for the regime.],
    [#strong[Customs Transit (`TR 8`) or Bonded Warehousing Entry (`IM 7`, CPC `7100`)]], [#strong[Leave Blank (`""`)]], [Quota deductions apply only when goods are released into free circulation/home consumption (`IM 4`) or permanently exported (`EX 1`) under an export quota. Do not enter a quota code upon entry into a bonded warehouse (`7100`); enter it only upon ex-warehouse clearance (`4071`) if applicable.],
  )]
  , kind: table
  )

== Summary Rule for Declarants
- #strong[Never enter placeholder text] such as `"NONE"`, `"N/A"`, `"0"`, or `"NO QUOTA"` in Box 39. Because ASYCUDA World validates any non-empty string in Box 39 against its active Quota Reference table, entering dummy characters will immediately trigger a validation error (`Invalid Quota Reference Code`).
- Populate #strong[Quota Reference Code] #strong[only] when a valid, active quota code has been officially issued or published in the ASYCUDA World Tariff/Quota database for the declared HS code, origin, and importer/exporter TIN.

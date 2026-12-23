#strong[Box 37 (Customs Procedure)] is the central hub of cross-field validation in #strong[ASYCUDA World]:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 1 --- Declaration (`type-of-declaration`, `general-procedure-code`)]], [The 4-digit `Extended Procedure Code (4-digit)` in Box 37 must correspond directly to the declaration model in Box 1: `IM` + `4` requires `40xx` (or `4xxx`); `IM` + `5` requires `51xx`/`53xx`\; `IM` + `7` requires `71xx`\; `EX` + `1` requires `10xx`\; `EX` + `3` requires `30xx`/`31xx`\; `TR`/`IM` + `8` requires `80xx`.], [#strong[Hard Error]: ASYCUDA World immediately rejects any item line whose Box 37 first digit does not match Box 1.],
    [#strong[Box 40 --- Transport Document / Previous Declaration]], [Whenever the last two digits of `Extended Procedure Code (4-digit)` are not `00` (e.g., `4071`, `4053`, `3051`, `3071`), Box 40 must reference the prior SAD registration number and line item being discharged.], [#strong[Hard Error]: Automated write-off validation verifies that the prior SAD exists, belongs to the declared regime, and has sufficient remaining balance.],
    [#strong[Box 49 --- Identification of Warehouse (`warehouse-code`)]], [Whenever `Extended Procedure Code (4-digit)` involves a customs bonded warehouse (`7100` entry into warehouse, `4071` clearance from warehouse for home use, `3071` re-export from warehouse), Box 49 must be populated with a valid licensed warehouse code and warehouse delay period.], [#strong[Hard Error]: Missing Box 49 when Box 37 contains `71` blocks SAD validation; conversely, entering Box 49 on a direct `4000` declaration triggers an error.],
    [#strong[Box 47 --- Calculation of Taxes (`method-of-payment`)]], [The 7-digit CPC (`Extended Procedure Code (4-digit)` + `National Procedure Code (3-digit)`) controls the tax calculation and Method of Payment (`MOP`) in Box 47 (e.g., `4000-000` assesses payable duties/taxes; `4000-030`/`032` sets QIP relief as state-borne/exempt; `7100-000` or `5100-000` suspends duties under guarantee/bond).], [#strong[Automated Engine Control]: Box 47 tax lines are automatically generated and locked according to the Box 37 procedure code.],
    [#strong[Box 44 / Attached Document & Write Off Tab]], [When a national exemption code (e.g., `030`, `032` for QIP Master List, `001` for diplomatic relief) is declared in `National Procedure Code (3-digit)`, the corresponding authorization/Master List number must be attached in the #strong[Attached Document] tab and written off in the #strong[Write Off] tab.], [#strong[Hard Error]: ASYCUDA World blocks registration if the mandatory supporting exemption document or CNSW Master List quota write-off is missing.],
    [#strong[Box 8 / Box 2 --- TIN Eligibility Check]], [Certain national procedure codes (such as QIP exemptions, Export Processing Zone / Special Economic Zone `SEZ` procedures, or Authorized Economic Operator regimes) are restricted in the ASYCUDA World database to specific registered TINs in #strong[Box 8] or #strong[Box 2].], [#strong[Hard Error]: Declaring a restricted national procedure code under an unauthorized TIN results in immediate rejection.],
  )]
  , kind: table
  )

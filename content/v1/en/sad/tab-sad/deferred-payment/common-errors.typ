#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering a commercial bank account number or `L/C` number in Box 48]], [Declarants confuse Box 48 (#strong[48 - Deferred Payment]) with Box 28 (#strong[28 - Financial and Banking Data]) and type their commercial bank account number or `L/C` reference into #strong[Deferred / Prepayment Account Reference]. ASYCUDA World rejects the SAD because the string is not a valid GDCE accounting code in `ACC.TAB`.], [Leave Box 48 blank `""` unless using a formal GDCE-registered Prepayment or Deferred Credit Account. Commercial bank and `L/C` references belong in Box 28.],
    [#strong[\2. Assessment blocked due to insufficient balance in the Prepayment / Credit Account]], [Declarant enters a valid #strong[Deferred / Prepayment Account Reference] in Box 48, but the total payable taxes in Box 47 exceed the remaining balance in that account.], [Check the real-time account balance in ASYCUDA World before assessment. Either top up the prepayment account or remove the code from Box 48 to pay the Assessment Notice directly via `e-Payment`.],
    [#strong[\3. Entering another client's Prepayment Account code]], [A customs broker reuses a previous SAD template and forgets to clear or update the previous importer's #strong[Deferred / Prepayment Account Reference] in Box 48. ASYCUDA World blocks registration due to TIN mismatch with Box 8.], [Always verify that Box 48 is either blank `""` or matches the specific account authorized for the TIN declared in Box 8 / Box 14.],
    [#strong[\4. Confusing Box 48 (Deferred Duty Payment) with Box 52 (Transit / Suspense Guarantee)]], [Declarant enters a customs transit bond or temporary admission guarantee number (`Box 52`) into Box 48.], [Use Box 48 strictly for #strong[duty/tax prepayment or credit settlement accounts], and use Box 52 (#strong[52 - Guarantee]) for transit or suspense regime security bonds.],
  )]
  , kind: table
  )

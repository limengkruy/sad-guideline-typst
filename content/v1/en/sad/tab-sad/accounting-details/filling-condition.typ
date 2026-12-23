== System-Generated vs. Declarant-Populated Sub-Fields
Most sub-fields in #strong[Box B (Accounting Details)] are #strong[system-generated and locked] by #strong[ASYCUDA World] at specific stages of the customs clearance lifecycle (Registration -\> Assessment -\> Payment Receipt -\> Post-Entry Amendment):

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field Title], [Entry Responsibility], [Lifecycle Stage / Condition],),
    table.hline(),
    [#strong[`Manual Adjusted Tax Amount (KHR)`]], [#strong[Conditional (Officer / Declarant)]], [Normally `0`. Populated only when a manual declaration-level tax adjustment is specifically authorized.],
    [#strong[`Mode of Payment`]], [#strong[Auto-Populated / Selectable]], [Populated automatically based on #strong[Box 28 / Box 48] and #strong[Box 37 / Box 47] payment mode configuration (e.g., `"E-PAYMENT"`, `"CASH"`, `"BANK GUARANTEE"`).],
    [#strong[`Assessment Serial`]], [#strong[System-Generated]], [Automatically stamped as `"A"` when the SAD is assessed.],
    [#strong[`Assessment Number`]], [#strong[System-Generated]], [Automatically assigned sequential integer upon SAD assessment (`A-Number`).],
    [#strong[`Post Entry Amendment Number`]], [#strong[System-Generated]], [`0` for initial assessment; incremented (`1`, `2`, …) only when a formal Post-Entry amendment is processed.],
    [#strong[`Assessment Date`]], [#strong[System-Generated]], [Automatically stamped (`DD/MM/YYYY`) upon SAD assessment.],
    [#strong[`Receipt Serial`]], [#strong[System-Generated]], [Automatically stamped as `"R"` when payment is confirmed and receipted.],
    [#strong[`Customs Receipt Number`]], [#strong[System-Generated]], [Automatically assigned sequential integer (`R-Number`) upon e-Payment or cashier settlement.],
    [#strong[`Receipt Date`]], [#strong[System-Generated]], [Automatically stamped (`DD/MM/YYYY`) upon receipt generation.],
    [#strong[`Guarantee Amount (KHR)`]], [#strong[Conditionally Mandatory]], [Populated (`> 0`) for duty-suspense or transit regimes (`5100`, `5300`, `7100`, `8000`) requiring a customs guarantee; `0` for standard duty-paid imports/exports.],
    [#strong[`Guarantee Date`]], [#strong[Conditionally Mandatory]], [Populated (`DD/MM/YYYY`) whenever `Guarantee Amount (KHR)` is greater than zero; otherwise `""`.],
    [#strong[`Global Declaration Taxes & Fees (KHR)`]], [#strong[System-Calculated]], [Automatically calculated for every SAD based on #strong[Prakas No. 452 MEF.BK] (Customs Processing Fee `CPF` and scanning fee).],
    [#strong[`Total Declaration Duties & Taxes Payable (KHR)`]], [#strong[System-Calculated]], [Automatically calculated for every SAD as the grand total of all payable item taxes (#strong[Box 47]) plus `Global Declaration Taxes & Fees (KHR)`.],
  )]
  , kind: table
  )

#divider()

== Detailed Sub-Field Conditions
=== Manual Adjusted Tax Amount (KHR)
Remains `0` for all standard declarations where taxes are computed automatically via #strong[Box 47].

=== Mode of Payment
Reflects the active settlement channel (primarily `"E-PAYMENT"` via GDCE partner commercial banks and NBC Bakong, or `"BANK GUARANTEE"` for suspense regimes).

=== Assessment Serial
Assigned `"A"` by ASYCUDA World upon assessment.

=== Assessment Number
Assigned sequentially per customs office and calendar year upon assessment.

=== Post Entry Amendment Number
Remains `0` unless the SAD undergoes a formal post-clearance amendment (`Post-Entry`).

=== Assessment Date
Stamped in `DD/MM/YYYY` format when `Assessment Number` is generated.

=== Receipt Serial
Assigned `"R"` by ASYCUDA World when the payment receipt is issued.

=== Customs Receipt Number
Generated automatically when the electronic bank payment message (or cashier receipt) settles the `A-Number`.

=== Receipt Date
Stamped in `DD/MM/YYYY` format when `Customs Receipt Number` is generated.

=== Guarantee Amount (KHR)
Required when goods are cleared under temporary admission (`5300`), inward processing (`5100` where guaranteed), bonded warehousing (`7100`), or customs transit (`8000`).

=== Guarantee Date
Required whenever `Guarantee Amount (KHR)` is populated; must be a valid date (`DD/MM/YYYY`).

=== Global Declaration Taxes & Fees (KHR)
Payable even on QIP duty-exempt declarations (`030`/`032` in Box 37), since the Customs Processing Fee (`CPF`) and scanning fees are administrative service fees rather than import duties.

=== Total Declaration Duties & Taxes Payable (KHR)
Must be settled in full (producing a valid `R-Number`) before a Cargo Release Order / Exit Note can be issued.

== 1. Document Serial Letters on the Assessment Notice
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Serial Code], [Field Location], [Meaning and Operational Stage],),
    table.hline(),
    [#strong[`C`]], [#strong[Registration Serial]], [#strong[Registered Customs Declaration (`C-Number`):] Assigned when the declarant formally lodges and registers the SAD on ASYCUDA World.],
    [#strong[`A`]], [#strong[Assessment Serial]], [#strong[Assessed / Liquidated Declaration (`A-Number`):] Assigned when the customs system (or assessing officer) validates and liquidates the duties, taxes, and fees payable.],
    [#strong[`R`]], [#strong[Receipt Serial]], [#strong[Official Customs Payment Receipt (`R-Number`):] Assigned when the assessed duties and taxes are settled via e-Payment or at the customs cashier.],
    [#strong[`S`]], [#strong[Assessment Statement Serial]], [#strong[Assessment Statement Reference (`S-Number`):] Assigned to track the official printed/electronic assessment statement notice.],
  )]
  , kind: table
  )

#divider()

== 2. Standard Cambodian Duty, Tax & Fee Codes (`Item-Level Taxes Grid` & `Declaration Global Taxes Grid`)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Tax Code], [English Name], [Khmer Name], [Calculation Formula (Standard Import)],),
    table.hline(),
    [#strong[`COP`]], [#strong[Customs Duty (Import Duty)]], [ពន្ធគយនាំចូល], [$upright("CIF Customs Value (KHR)") times upright("Tariff Rate ")\(0 %\,7 %\,15 %\,35 %\)$],
    [#strong[`AT`]], [#strong[Additional Tax (Petroleum)]], [ពន្ធបន្ថែមលើផលិតផលប្រេងកាត], [$upright("Quantity (Liters)") times upright("Specific Rate per Liter")$],
    [#strong[`SOP`]], [#strong[Special Tax (Excise Tax)]], [អាករពិសេស], [$\(upright("CIF Value") + upright("COP") + upright("AT")\)times upright("Special Tax Rate")$],
    [#strong[`VOP`]], [#strong[Value Added Tax (VAT)]], [អាករលើតម្លៃបន្ថែម], [$\(upright("CIF Value") + upright("COP") + upright("AT") + upright("SOP")\)times 10 %$],
    [#strong[`EXD`]], [#strong[Export Duty]], [អាករនាំចេញ], [$upright("FOB Export Value (KHR)") times upright("Export Duty Rate")$],
    [#strong[`CPF`]], [#strong[Customs Processing Fee]], [កម្រៃសេវារដ្ឋបាលគយ], [Fixed fee per declaration/container under Prakas No. 452 MEF.GDCE (e.g., `60,000 KHR` for standard full declaration).],
    [#strong[`SCF`]], [#strong[Container Scanning Fee]], [កម្រៃសេវាស្កែនកុងតឺន័រ], [Applicable container scanning fee in KHR under Prakas No. 452 MEF.GDCE (e.g., `80,000 KHR` per 20' container / `128,000 KHR` per 40' container).],
  )]
  , kind: table
  )

#divider()

== 3. Method of Payment (`MP`) Codes in the Tax Grids
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([MP Code], [Description], [Effect on #strong[Grand Total Assessed Amount Payable (KHR)]],),
    table.hline(),
    [#strong[`1`]], [#strong[Cash / Electronic Payment (Payable)]], [#strong[Included (`+`)] in `Total Items Duties & Taxes (KHR)` and `Grand Total Assessed Amount Payable (KHR)`. Must be paid before cargo release.],
    [#strong[`2`]], [#strong[Suspended / Exempted (Tax Relief / Guarantee)]], [#strong[Excluded (`0`)] from immediate cash payment (used for QIP Master List exemptions under `CPC 4000`/`5100`, diplomatic exemptions, or bonded warehousing `IM 7` covered by guarantee).],
  )]
  , kind: table
  )

#divider()

== 4. Payment Settlement Status (`Payment Settlement Status`) Codes
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Status Value], [Meaning], [Customs Clearance Implication],),
    table.hline(),
    [#strong[`PAID`]], [Full assessed amount has been settled and an official `R-Number` receipt has been generated.], [Cargo is eligible for selectivity release / issuance of the Customs Exit Note.],
    [#strong[`UNPAID`]], [Assessment Notice (`A-Number`) has been issued, but payment has not yet been received.], [Cargo release is blocked until payment is confirmed via e-Payment or cashier.],
    [#strong[`GUARANTEED`]], [Duties and taxes are secured by an approved Bank Guarantee, Deposit, or Transit/Warehouse Bond (`IM 7` / `IM 8`).], [Conditional release for transit, warehousing, or temporary admission is permitted.],
    [#strong[`PARTIALLY PAID`]], [Only a portion of the assessed amount has been settled (e.g., following a post-entry reassessment where additional duty remains due).], [Cargo or post-entry clearance remains on hold until the remaining balance in #strong[Amount for Payment Status in KHR] is settled.],
  )]
  , kind: table
  )

=== 1. ASYCUDA World Tax Type Codes in Item Tax Assessment Grid
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Tax Type Code (`type`)], [Official Tax Name], [Statutory Tax Base Formula], [Typical Rates in Cambodia],),
    table.hline(),
    [`COP` (or `CD`)], [#strong[Customs Duty (Import Duty)]], [$upright("Tax Base") = upright("Customs Value (Box 46 in KHR)")$], [`0%`, `7%`, `15%`, `35%` (MFN), or preferential FTA rate (`0%`--`5%`, etc.)],
    [`SOP` (or `ST`)], [#strong[Special Tax (Excise Tax)]], [$upright("Tax Base") = upright("Customs Value (Box 46)") + upright("COP")$], [`0%`, `5%`, `10%`, `15%`, `20%`, `25%`, `30%`, `35%`, `45%`--`70%` (vehicles, beverages, tobacco, electronics, fuel)],
    [`AT`], [#strong[Additional Tax on Petroleum Products]], [$upright("Tax Base") = upright("Quantity in Liters (Box 41)")$], [Specific rate: `$0.02 / Liter` (Gasoline) or `$0.04 / Liter` (Diesel), converted to `KHR` via Box 23],
    [`VOP` (or `VAT`)], [#strong[Value Added Tax (VAT)]], [$upright("Tax Base") = upright("Customs Value (Box 46)") + upright("COP") + upright("SOP") + upright("AT")$], [`10%` (Standard single rate) or `0%` (exempted agricultural inputs / exports)],
    [`EXP` (or `ED`)], [#strong[Export Duty / Export Tax]], [$upright("Tax Base") = upright("FOB Export Customs Value (Box 46 in KHR)")$], [`0%` (most exports), or progressive/specific rates (`2%`, `5%`, `10%`, `15%`, `20%`, `50%`) on natural rubber, semi-processed wood, stone, and sand],
  )]
  , kind: table
  )

#divider()

=== 2. Mode of Payment (`MP`) Codes (`mp` & `total-tax-mp`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Mode of Payment Code], [Meaning], [Operational Application],),
    table.hline(),
    [`"1"`], [#strong[Payable (Cash / Electronic Payment / Bank Settlement)]], [Duties and taxes that must be paid by the importer/exporter (or debited from a prepayment/deferred account in Box 48) before customs release. Included in #strong[Total Item Taxes Payable (KHR)].],
    [`"0"`], [#strong[Exempted / State Burden (Impôt à la charge de l'État) / Suspended]], [Duties and taxes exempted under QIP Master List (`030`/`032`), Diplomatic (`010`), Government Project (`020`), or suspended under Bonded Warehousing (`7100`) / Temporary Admission (`5100`). Excluded from #strong[Total Item Taxes Payable (KHR)].],
  )]
  , kind: table
  )

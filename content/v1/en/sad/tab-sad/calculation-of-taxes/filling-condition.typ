#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Item Tax Assessment Grid]], [#strong[System-Calculated (Mandatory)]], [Automatically populated by ASYCUDA World for #strong[every item] on all import (`IM`), export (`EX`), and transit (`TR`) declarations based on the declared HS code (Box 33), tariff preference (Box 36), procedure code (Box 37), supplementary quantity (Box 41), and customs value (Box 46).],
    [#strong[Total Item Taxes Payable (KHR)]], [#strong[System-Calculated (Mandatory)]], [Automatically calculated by summing all tax rows in #strong[Item Tax Assessment Grid] where `MP = "1"`. Displays `0` when all duties and taxes are `0%`, exempted, or suspended (`MP = "0"`).],
    [#strong[Item Taxes Mode of Payment]], [#strong[System-Calculated (Mandatory)]], [Automatically populated as `"1"` when payable taxes exist on the item, or `"0"` when all taxes on the item are exempted/suspended.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[Standard Duty-Paid Home Use Imports (`CPC 4000 000`):]
  - ASYCUDA World populates #strong[Item Tax Assessment Grid] with `COP` (Customs Duty), `SOP` (Special Tax, if applicable), `AT` (Additional Tax, if applicable), and `VOP` (10% VAT), all with Mode of Payment `MP = "1"`, and computes the total payable in #strong[Total Item Taxes Payable (KHR)].
+ #strong[Imports Under Preferential Tariff Agreements (`ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA` in Box 36):]
  - ASYCUDA World applies the reduced or `0%` preferential rate to `COP` (Customs Duty), while continuing to assess applicable `SOP` (Special Tax) and `VOP` (10% VAT) with `MP = "1"`.
+ #strong[Exempted / State-Burden Imports (e.g., QIP Master List `4000 030` / `4000 032`, Diplomatic `4000 010`, Aid `4000 020`) & Suspense Regimes (`7100 000`, `5100 000`):]
  - ASYCUDA World calculates the theoretical duties and taxes in #strong[Item Tax Assessment Grid] for fiscal accounting and bond guarantee tracking, but sets their Mode of Payment to `MP = "0"` (or deducts them from #strong[Total Item Taxes Payable (KHR)]) in accordance with the National Procedure Code in Box 37.

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Calculating Special Tax (`SOP`) or VAT (`VOP`) on the raw CIF value instead of the cascading tax base]], [Declarants manually estimating taxes multiply the Special Tax rate (`SOP`) or `10%` VAT (`VOP`) directly by Box 46 (`Customs Value`) instead of including prior taxes in the base, leading to an under-estimation of funds needed for e-Payment.], [Always apply Cambodia's statutory cascading tax formula: $upright("SOP Base") = upright("CIF") + upright("COP")$, and $upright("VOP Base") = upright("CIF") + upright("COP") + upright("SOP") + upright("AT")$.],
    [#strong[\2. Expecting `MP = "0"` (Exemption) without selecting the correct National Procedure Code in Box 37]], [A QIP investor imports Master List raw materials but leaves Box 37 National Procedure Code as `000` (Normal Duty Paid) instead of `030` / `032`. ASYCUDA World assesses all taxes with `MP = "1"` (Payable).], [Verify both sub-boxes of Box 37 (`Extended Procedure Code` + `National Procedure Code`) and attach the approved CDC QIP Master List in Box 44 so that Box 47 sets `MP = "0"`.],
    [#strong[\3. Preferential `0%` Customs Duty (`COP`) not applied in Box 47 despite attaching a Certificate of Origin]], [Declarant attaches a Form D or Form E in Box 44, but leaves Box 36 (#strong[36 - Tariff Preference]) blank or set to `NORMAL`. ASYCUDA World calculates standard MFN Customs Duty in Box 47.], [Always select the applicable FTA code (`ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`) in Box 36 so that Box 47 applies the preferential `COP` rate.],
    [#strong[\4. Incorrect Additional Tax (`AT`) on petroleum due to wrong unit quantity in Box 41]], [Entering net weight (`kg`) or metric tons (`MT`) instead of liters (`LTR`) in Box 41 causes an erroneous Additional Tax (`AT`) and cascading VAT (`VOP`) calculation in Box 47.], [Double-check Box 41 (`Supplementary Unit Quantity` in `LTR`) for all petroleum imports under Chapter 27.],
  )]
  , kind: table
  )

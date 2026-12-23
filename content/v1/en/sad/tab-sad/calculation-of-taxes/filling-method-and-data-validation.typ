=== Step-by-Step Verification Method
Because Box 47 (#strong[47 - Calculation of Taxes]) is #strong[system-calculated] by ASYCUDA World's tariff and taxation engine, declarants do not manually type tax amounts. Instead, declarants must verify the calculated tax grid using the following steps:

+ #strong[Verify Upstream Input Fields Driving Box 47:]
  - #strong[Box 33 (`33 - Commodity Code (HS)`):] Confirm the 8-digit AHTN code and 2-digit National Precision Code (`00`, `01`, etc.).
  - #strong[Box 36 (`36 - Tariff Preference`):] Confirm whether `NORMAL` (MFN) or an FTA preference code (`ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`) is selected.
  - #strong[Box 37 (`37 - Customs Procedure`):] Confirm the 4-digit Extended Procedure Code (e.g., `4000`) and 3-digit National Procedure Code (e.g., `000` for duty-paid or `030` for QIP exemption).
  - #strong[Box 41 (`41 - Supplementary Units`) & Box 46 (`46 - Customs / Statistical Value (KHR)`):] Confirm the supplementary quantity and the calculated dutiable customs value in `KHR`.
+ #strong[Review Item Tax Assessment Grid, Total Item Taxes Payable (KHR), and Item Taxes Mode of Payment:]
  - Verify each row in #strong[Item Tax Assessment Grid] (`COP`, `SOP`, `AT`, `VOP`, `EXP`) against Cambodia's statutory cascading tax formulas:
    + #strong[Customs Duty (`COP`):]
      $ upright("COP") = upright("Customs Value (Box 46)") times upright("CD Rate") $
    + #strong[Special Tax (`SOP`):]
      $ upright("SOP") =\(upright("Customs Value (Box 46)") + upright("COP")\)times upright("ST Rate") $
    + #strong[Additional Tax on Petroleum (`AT`, if applicable):]
      $ upright("AT") = upright("Liters (Box 41)") times upright("Specific Rate per Liter") times upright("Exchange Rate (Box 23)") $
    + #strong[Value Added Tax (`VOP`):]
      $ upright("VOP") =\(upright("Customs Value (Box 46)") + upright("COP") + upright("SOP") + upright("AT")\)times 10 % $
  - Confirm that #strong[Total Item Taxes Payable (KHR)] equals the sum of all tax rows with `MP = "1"` and that #strong[Item Taxes Mode of Payment] reflects the correct payment mode (`"1"` or `"0"`).

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Structure], [Validation Rule],),
    table.hline(),
    [#strong[Item Tax Assessment Grid]], [`list`], [Array of tax objects (`type`, `tax-base`, `rate`, `amount`, `mp`)], [Each row is validated against the active `TAR.TAB` and `CPC` taxation rules in ASYCUDA World. Tax bases and amounts are non-negative numbers in `KHR`.],
    [#strong[Total Item Taxes Payable (KHR)]], [`number`], [Non-negative integer/number (`>= 0`) in `KHR`], [Must equal $sum upright("amount")_k$ for all rows in #strong[Item Tax Assessment Grid] where `mp == "1"`.],
    [#strong[Item Taxes Mode of Payment]], [`text`], [Single character code (`"1"` or `"0"`)], [Must be `"1"` when payable taxes are assessed (`Total Item Taxes Payable (KHR) > 0`), or `"0"` when exempted/suspended.],
  )]
  , kind: table
  )

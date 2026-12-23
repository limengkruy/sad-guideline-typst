ASYCUDA World links Box 47 (#strong[47 - Calculation of Taxes]) to commodity, preference, procedure, valuation, and accounting fields across the SAD:

+ #strong[Box 47 vs. Box 46 (`customs-value` --- 46 - Customs / Statistical Value (KHR)):]
  - The `tax-base` of the first ad valorem duty row (`COP` for imports or `EXP` for exports) in #strong[Item Tax Assessment Grid] must equal the #strong[Dutiable Customs Value (KHR)] in Box 46.
  - Each subsequent cascading tax row (`SOP` and `VOP`) includes the preceding assessed duty/tax amounts in its `tax-base`.
+ #strong[Box 47 vs. Box 33 (`commodity-code`), Box 34 (`country-of-origin-code`), & Box 36 (`preference`):]
  - The duty rate (`rate`) applied to `COP` in #strong[Item Tax Assessment Grid] is determined by the 8-digit HS code in Box 33 under MFN (`NORMAL` in Box 36) or the preferential FTA schedule claimed in Box 36 for the Country of Origin in Box 34a.
+ #strong[Box 47 vs. Box 37 (`procedure` --- 37 - Customs Procedure) & Box 44 (`additional-information`):]
  - When Box 37 declares a duty-paid procedure (`4000 000`), all assessed tax rows carry Mode of Payment `mp = "1"`.
  - When Box 37 declares a tax-exempt or state-burden procedure (such as `4000 030` / `4000 032` for QIP Master List imports, `4000 010` for diplomatic goods, or `7100 000` for bonded warehousing), ASYCUDA World sets the exempted/suspended tax rows to `mp = "0"` provided a valid exemption authorization (e.g., CDC QIP Master List reference) is entered in Box 44 / Attached Documents.
+ #strong[Sum of Box 47 Across All Items vs. Box B (`accounting-details`) & Assessment Notice (`tab-assessment-notice`):]
  - The sum of #strong[Total Item Taxes Payable (KHR)] across all item lines on the SAD (plus any global processing/scanning fees) equals the #strong[Total Amount to Be Paid (KHR)] on the #strong[Assessment Notice (`tab-assessment-notice`)] and in Box B (#strong[B - Accounting Details]).

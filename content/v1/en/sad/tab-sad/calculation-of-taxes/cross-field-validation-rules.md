ASYCUDA World links Box 47 (**47 - Calculation of Taxes**) to commodity, preference, procedure, valuation, and accounting fields across the SAD:

1. **Box 47 vs. Box 46 (`customs-value` - 46 - Customs / Statistical Value (KHR)):**
   - The `tax-base` of the first ad valorem duty row (`COP` for imports or `EXP` for exports) in **Item Tax Assessment Grid** must equal the **Dutiable Customs Value (KHR)** in Box 46.
   - Each subsequent cascading tax row (`SOP` and `VOP`) includes the preceding assessed duty/tax amounts in its `tax-base`.
2. **Box 47 vs. Box 33 (`commodity-code`), Box 34 (`country-of-origin-code`), & Box 36 (`preference`):**
   - The duty rate (`rate`) applied to `COP` in **Item Tax Assessment Grid** is determined by the 8-digit HS code in Box 33 under MFN (`NORMAL` in Box 36) or the preferential FTA schedule claimed in Box 36 for the Country of Origin in Box 34a.
3. **Box 47 vs. Box 37 (`procedure` - 37 - Customs Procedure) & Box 44 (`additional-information`):**
   - When Box 37 declares a duty-paid procedure (`4000 000`), all assessed tax rows carry Mode of Payment `mp = "1"`.
   - When Box 37 declares a tax-exempt or state-burden procedure (such as `4000 030` / `4000 032` for QIP Master List imports, `4000 010` for diplomatic goods, or `7100 000` for bonded warehousing), ASYCUDA World sets the exempted/suspended tax rows to `mp = "0"` provided a valid exemption authorization (e.g., CDC QIP Master List reference) is entered in Box 44 / Attached Documents.
4. **Sum of Box 47 Across All Items vs. Box B (`accounting-details`) & Assessment Notice (`tab-assessment-notice`):**
   - The sum of **Total Item Taxes Payable (KHR)** across all item lines on the SAD (plus any global processing/scanning fees) equals the **Total Amount to Be Paid (KHR)** on the **Assessment Notice (`tab-assessment-notice`)** and in Box B (**B - Accounting Details**).

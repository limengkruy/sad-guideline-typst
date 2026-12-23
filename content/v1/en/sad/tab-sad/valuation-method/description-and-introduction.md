## Purpose and Scope

**Box 43 (Valuation Method)** on the item segment of the Single Administrative Document (SAD) in the **ASYCUDA World** system records the **WTO Customs Valuation Agreement Method Code (`1` to `6`)** applied to determine the dutiable customs value of the specific imported commodity item, in accordance with **Articles 21 and 22 of the Law on Customs (2007)**, **Prakas No. 387 MEF.BK (2008)**, **Prakas No. 776 MEF.BK**, and **Prakas No. 1447 MEF.BK**.

Under the World Trade Organization (WTO) Agreement on Implementation of Article VII of the GATT 1994 (Customs Valuation Agreement), Cambodia applies a strict **six-method sequential hierarchy** for valuing imported goods. The primary basis for customs valuation is **Method 1 (Transaction Value)**—the price actually paid or payable for the goods when sold for export to Cambodia, adjusted in accordance with statutory additions (freight, insurance, royalties, assists, commissions) in the **Valuation Note** tab. Only when Method 1 cannot be legally applied or is rejected after consultation may the subsequent methods (`2` through `6`) be applied in strict sequential order.

---

## Core Sub-Field Overview

### Valuation Method Code

- **Data Type**: 1-character code (`text`, values `"1"`, `"2"`, `"3"`, `"4"`, `"5"`, `"6"`, or `""` for exports/transit)
- **Entry Method**: Select the applicable WTO Customs Valuation Method code from the ASYCUDA World reference dropdown list for imported item lines, or leave blank (`""`) when not applicable (such as outright export declarations).
- **Function**: Documents the legal basis under Articles 21–22 of the Law on Customs used to establish the item's dutiable CIF customs value in **Box 46 (Customs / Statistical Value (KHR))** and links the SAD item line to the **Valuation Note** and **CVDS (Customs Valuation Database System)** tabs.

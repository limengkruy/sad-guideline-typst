## Purpose and Scope

**Box 36 (Tariff Preference)** on the item segment of the Single Administrative Document (SAD) in the **ASYCUDA World** system records the **Preferential Trade Agreement Code** under which the declarant claims a reduced or zero preferential Customs Duty rate for the specific commodity line item, in accordance with **Prakas No. 1447 MEF.BK** and Cambodia's Free Trade Agreements (FTAs) and unilateral tariff preference schemes.

When goods originate in a contracting partner country and satisfy the applicable Rules of Origin (ROO), operational certification procedures, and consignment requirements, entering the appropriate code in Box 36 instructs the ASYCUDA World tariff engine to substitute the standard Most-Favored-Nation (MFN) customs duty rate with the preferential tariff rate scheduled under that agreement for the declared 8-digit AHTN code in **Box 33 (Commodity Code (HS))**.

---

## Core Sub-Field Overview

### Tariff Preference Code

- **Data Type**: Alphanumeric (`text`, up to 8 characters)
- **Entry Method**: Select the preferential trade agreement code from the ASYCUDA World reference dropdown list when claiming a preferential tariff rate, or leave blank (`""`) when normal MFN duty rates apply.
- **Function**: Links the item line to the corresponding preferential tariff schedule in the Cambodia Customs Tariff Book, activates origin eligibility checks against **Box 34 (Country of Origin Code)**, and triggers mandatory documentary verification of the supporting Certificate of Origin (C/O) or Approved Exporter Declaration of Origin in **Box 44 (Additional Information / Documents Produced)** and the **Attached Document** tab.

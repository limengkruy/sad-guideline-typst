#strong[Official Customs Exchange Rate] in Box `23 - Customs Exchange Rate` is tightly linked to the financial and valuation fields across the SAD:

+ #strong[Direct Dependency on `Box 22 - Currency and Total Invoice Amount`:]
  - #strong[Official Customs Exchange Rate] is determined strictly by `Invoice Currency Code (Sub-box 1)` in `Box 22`.
  - If `Box 22` currency code is `KHR`, #strong[Official Customs Exchange Rate] must equal `1`.
  - If `Box 22` currency code is a foreign currency (such as `USD`, `EUR`, `CNY`, or `THB`), #strong[Official Customs Exchange Rate] must equal the official GDCE conversion rate for that currency on the registration date.
+ #strong[Date Dependency on `Box A - Register Date`:]
  - Under Cambodian customs rules, the applicable exchange rate is the official rate in force on the date the declaration is registered (`Register Date` in `Box A`), not the commercial invoice issue date, contract date, or Bill of Lading date.
+ #strong[Synchronization with the `Valuation Note` Tab and `Box 46 - Customs / Statistical Value (KHR)`:]
  - The invoice currency exchange rate in the #strong[Valuation Note] (`SAD - Valuation Note - General Segment` and `Valuation Note - Item Segment`) must match #strong[Official Customs Exchange Rate] in `Box 23`.
  - For each item, the converted item price in `KHR` (`Box 42 Item Price` × `Box 23 Official Customs Exchange Rate`) plus apportioned valuation adjustments (`Box 45`) must equal `Box 46 - Customs / Statistical Value (KHR)`.

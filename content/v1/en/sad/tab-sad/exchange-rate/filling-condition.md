The completion behavior of **Official Customs Exchange Rate** in Box `23 - Customs Exchange Rate` is determined automatically whenever an invoice currency code is selected in `Box 22`.

| Field Title | Requirement Status | Population Method | Applicable Procedures & Conditions |
|---|---|---|---|
| **Official Customs Exchange Rate** | Mandatory (M) (when `Box 22` is completed) | Auto-populated / Read-only | Automatically populated by ASYCUDA World from the official GDCE exchange rate table whenever a valid ISO 3-letter currency code is selected in `Box 22 - Currency and Total Invoice Amount`. Displays `1` when `Box 22` currency is `KHR`. |

Declarants cannot manually overwrite **Official Customs Exchange Rate**. The rate displayed during draft preparation reflects the active rate on the current system date, and is locked to the official rate in force on the date of customs registration (`Register Date` in `Box A`).

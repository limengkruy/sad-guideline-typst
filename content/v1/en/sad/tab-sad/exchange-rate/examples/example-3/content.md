### Example 3: Intentional Validation Error - Zero or Negative Exchange Rate

In this error scenario, an unvalidated external XML/JSON file upload passes `0` (`"exchange-rate": 0`) or a missing currency code in `Box 22` fails to populate a valid positive multiplier. ASYCUDA World rejects the declaration because **Official Customs Exchange Rate** must be a strictly positive number (`> 0`) matching the official GDCE exchange rate table for the registration date.

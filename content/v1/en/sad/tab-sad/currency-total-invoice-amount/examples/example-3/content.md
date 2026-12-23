### Example 3: Intentional Validation Error - Non-ISO Currency Code and Negative Invoice Amount

In this invalid scenario, the declarant enters the informal abbreviation `"RMB"` instead of the ISO 4217 code `"CNY"` in **Invoice Currency Code (Sub-box 1)** and enters a negative number (`-500.00`) in **Total Commercial Invoice Amount (Sub-box 2)**. ASYCUDA World rejects the declaration because `"RMB"` is not a valid ISO 4217 code in the currency reference table and the total invoice amount must be a positive number greater than zero.

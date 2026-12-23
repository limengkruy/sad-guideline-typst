=== Official Customs Exchange Rate
#strong[Official Customs Exchange Rate] is a read-only numeric field (`number`) populated automatically by ASYCUDA World:

+ #strong[Triggering Population:] Select the 3-letter ISO currency code of the commercial invoice in `Box 22` (`Invoice Currency Code (Sub-box 1)`). ASYCUDA World immediately queries the central GDCE currency exchange table for the current date and populates #strong[Official Customs Exchange Rate].
+ #strong[Data Type & Format:]
  - #strong[Data Type:] Positive floating-point or integer number (`number`, e.g., `4100`, `4065`, `4450.5`, or `1` for `KHR`).
  - #strong[Validation Rule:] Must be strictly greater than `0` (`> 0`) and must match the official GDCE exchange rate active on the declaration registration date for the currency declared in `Box 22`.
+ #strong[Pre-Submission Check:]
  - Confirm that the currency code selected in `Box 22` matches the commercial invoice so that #strong[Official Customs Exchange Rate] pulls the correct currency rate.
  - If a draft declaration was prepared on an earlier date and is being registered after a new GDCE exchange rate bulletin takes effect, verify the refreshed #strong[Official Customs Exchange Rate] and resulting tax calculation in `Box 47` before submitting.

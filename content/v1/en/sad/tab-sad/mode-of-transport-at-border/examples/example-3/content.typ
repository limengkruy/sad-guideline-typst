=== Example 3: Intentionally Invalid Out-of-Range Transport Mode Code
This example illustrates an invalid entry where #strong[Border Mode of Transport Code] is set to `99` (`"mot-border-code": 99`). Because valid transport mode codes are single-digit integers (`1` through `9`) from the UN/CEFACT / ASYCUDA World lookup table, `99` fails reference-code validation and will be rejected.

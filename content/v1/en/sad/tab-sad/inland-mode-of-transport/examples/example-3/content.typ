=== Example 3: Intentionally Invalid Negative Transport Mode Code
This example illustrates an invalid entry where #strong[Inland Mode of Transport Code] is set to `-3` (`"mot-inland-code": -3`). Because transport mode codes must be valid single-digit positive integers (`1` through `9`) from the reference list or `null` when omitted, `-3` fails validation and will be rejected.

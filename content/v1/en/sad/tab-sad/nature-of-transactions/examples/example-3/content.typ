=== Example 3: Intentionally Invalid Multi-Digit / Negative Transaction Codes
This example demonstrates an invalid entry where #strong[Primary Transaction Code (Sub-box 1)] is set to `99` (a two-digit number outside the valid `1`--`9` single-digit reference range) and #strong[Secondary Transaction Code (Sub-box 2)] is set to `-1`. Both values fail reference-list and range validation.

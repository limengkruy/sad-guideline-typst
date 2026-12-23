=== Example 3: Invalid 6-Digit HS Code with Punctuation Rejected by ASYCUDA World (`example3.json`)
#strong[Scenario (Invalid Input):] A declarant enters a formatted 6-digit code `"8471.30"` in #strong[HS Commodity Code (8-digit)] and leaves #strong[National Precision Code 2] blank `""`. ASYCUDA World rejects the item because the code does not match an 8-digit AHTN tariff line in `TAR.TAB` and #strong[National Precision Code 2] is missing.

- #strong[HS Commodity Code (8-digit):] `8471.30` #emph[\(Invalid --- must be 8 continuous digits, e.g., `84713020`)]
- #strong[National Precision Code 2:] `""` #emph[\(Invalid --- mandatory, e.g., `00`)]
- #strong[National Precision Code 3:] `""`
- #strong[National Precision Code 4:] `""`
- #strong[National Precision Code 5:] `""`

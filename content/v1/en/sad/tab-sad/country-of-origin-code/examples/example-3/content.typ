=== Example 3: Invalid 3-Letter Country Code Rejected by ASYCUDA World (`example3.json`)
#strong[Scenario (Invalid Input):] A declarant enters a 3-letter code `"CHN"` instead of the 2-letter ISO 3166-1 alpha-2 code `"CN"` in #strong[Country of Origin Code (34a)] and enters an invalid region code `"99999"`. ASYCUDA World rejects the entry because #strong[Country of Origin Code (34a)] must be a valid 2-letter code in `CTY.TAB`.

- #strong[Country of Origin Code (34a):] `CHN` #emph[\(Invalid --- must be 2-letter ISO code `CN`)]
- #strong[Origin Region Code:] `99999` #emph[\(Invalid)]

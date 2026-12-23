=== Example 3: Invalid Location Code Rejected by ASYCUDA World (`example3.json`)
#strong[Scenario (Invalid Input):] A declarant enters a non-standard 3-character abbreviation `"SHV"` in #strong[Place of Loading/Discharge Code] and leaves #strong[Place of Loading/Discharge Name] empty `""`. ASYCUDA World rejects the entry because `"SHV"` is not a valid 5-character UN/LOCODE in the reference table (the correct UN/LOCODE is `"KHKOS"`).

- #strong[Place of Loading/Discharge Code:] `SHV` #emph[\(Invalid --- must be 5-character UN/LOCODE `KHKOS`)]
- #strong[Place of Loading/Discharge Name:] `""` #emph[\(Invalid --- cannot be empty)]

### Example 3: Invalid Location Code Rejected by ASYCUDA World (`example3.json`)

**Scenario (Invalid Input):** A declarant enters a non-standard 3-character abbreviation `"SHV"` in **Place of Loading/Discharge Code** and leaves **Place of Loading/Discharge Name** empty `""`. ASYCUDA World rejects the entry because `"SHV"` is not a valid 5-character UN/LOCODE in the reference table (the correct UN/LOCODE is `"KHKOS"`).

- **Place of Loading/Discharge Code:** `SHV` *(Invalid - must be 5-character UN/LOCODE `KHKOS`)*
- **Place of Loading/Discharge Name:** `""` *(Invalid - cannot be empty)*

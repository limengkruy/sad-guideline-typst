### Example 3: Invalid 3-Letter Country Code Rejected by ASYCUDA World (`example3.json`)

**Scenario (Invalid Input):** A declarant enters a 3-letter code `"CHN"` instead of the 2-letter ISO 3166-1 alpha-2 code `"CN"` in **Country of Origin Code (34a)** and enters an invalid region code `"99999"`. ASYCUDA World rejects the entry because **Country of Origin Code (34a)** must be a valid 2-letter code in `CTY.TAB`.

- **Country of Origin Code (34a):** `CHN` *(Invalid - must be 2-letter ISO code `CN`)*
- **Origin Region Code:** `99999` *(Invalid)*

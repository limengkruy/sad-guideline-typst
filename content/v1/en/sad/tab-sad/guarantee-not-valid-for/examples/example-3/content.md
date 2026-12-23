### Example 3: Invalid Unrecognized Transit Guarantee Code Rejected by ASYCUDA World (`example3.json`)

**Scenario (Invalid Input):** On a customs transit declaration (`IM 8`), a declarant enters an unregistered string `"INVALID_BOND_999"` in **Transit Guarantee Type Code**. ASYCUDA World rejects the declaration because the code does not exist in the transit guarantee table.

- **Transit Guarantee Type Code:** `INVALID_BOND_999` *(Invalid - not a valid transit guarantee code)*

### Example 3: Invalid 6-Digit HS Code with Punctuation Rejected by ASYCUDA World (`example3.json`)

**Scenario (Invalid Input):** A declarant enters a formatted 6-digit code `"8471.30"` in **HS Commodity Code (8-digit)** and leaves **National Precision Code 2** blank `""`. ASYCUDA World rejects the item because the code does not match an 8-digit AHTN tariff line in `TAR.TAB` and **National Precision Code 2** is missing.

- **HS Commodity Code (8-digit):** `8471.30` *(Invalid - must be 8 continuous digits, e.g., `84713020`)*
- **National Precision Code 2:** `""` *(Invalid - mandatory, e.g., `00`)*
- **National Precision Code 3:** `""`
- **National Precision Code 4:** `""`
- **National Precision Code 5:** `""`

### Example 3: Invalid Banking and Payment Data (`example3.json`)

**Scenario (Invalid Input):** A declarant enters an unregistered bank code `"UNKNOWN_BANK"`, a negative payment terms code `-1`, leaves the descriptions and bank name empty, and omits the required `L/C` reference. ASYCUDA World rejects the declaration due to invalid reference table codes.

- **Bank Code:** `UNKNOWN_BANK` *(Invalid - not in `BNK.TAB`)*
- **Terms of Payment Code:** `-1` *(Invalid - must be a positive code from the payment terms table)*
- **Payment Terms Description:** `""`
- **Bank Name:** `""`
- **Bank Branch Code:** `""`
- **Bank File / L/C Reference:** `""`

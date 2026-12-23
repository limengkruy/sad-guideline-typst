=== Example 3: Invalid Banking and Payment Data (`example3.json`)
#strong[Scenario (Invalid Input):] A declarant enters an unregistered bank code `"UNKNOWN_BANK"`, a negative payment terms code `-1`, leaves the descriptions and bank name empty, and omits the required `L/C` reference. ASYCUDA World rejects the declaration due to invalid reference table codes.

- #strong[Bank Code:] `UNKNOWN_BANK` #emph[\(Invalid --- not in `BNK.TAB`)]
- #strong[Terms of Payment Code:] `-1` #emph[\(Invalid --- must be a positive code from the payment terms table)]
- #strong[Payment Terms Description:] `""`
- #strong[Bank Name:] `""`
- #strong[Bank Branch Code:] `""`
- #strong[Bank File / L/C Reference:] `""`

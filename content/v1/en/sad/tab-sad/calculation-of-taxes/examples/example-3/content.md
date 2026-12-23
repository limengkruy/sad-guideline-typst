### Example 3: Invalid Negative Tax Amount and Unrecognized Payment Mode (`example3.json`)

**Scenario (Invalid Data):** An invalid payload containing an empty **Item Tax Assessment Grid** `[]`, a negative **Total Item Taxes Payable (KHR)** `-50000`, and an invalid **Item Taxes Mode of Payment** `"99"`.

- **Item Tax Assessment Grid:** `[]` *(Invalid)*
- **Total Item Taxes Payable (KHR):** `-50000` *(Invalid - tax payable cannot be negative)*
- **Item Taxes Mode of Payment:** `99` *(Invalid payment mode code)*

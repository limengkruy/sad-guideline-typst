### Example 3: Invalid Zero/Negative Quantity When Supplementary Unit Is Required (`example3.json`)

**Scenario (Invalid Input):** For a tariff line requiring `U` (Units) in **Supplementary Unit Code**, a declarant enters `-10` in **Supplementary Unit Quantity**. ASYCUDA World rejects the item because **Supplementary Unit Quantity** must be a positive number strictly greater than zero (`> 0`).

- **Supplementary Unit Code:** `U`
- **Supplementary Unit Quantity:** `-10` *(Invalid - quantity must be strictly greater than zero)*

=== Example 3: Invalid Zero/Negative Quantity When Supplementary Unit Is Required (`example3.json`)
#strong[Scenario (Invalid Input):] For a tariff line requiring `U` (Units) in #strong[Supplementary Unit Code], a declarant enters `-10` in #strong[Supplementary Unit Quantity]. ASYCUDA World rejects the item because #strong[Supplementary Unit Quantity] must be a positive number strictly greater than zero (`> 0`).

- #strong[Supplementary Unit Code:] `U`
- #strong[Supplementary Unit Quantity:] `-10` #emph[\(Invalid --- quantity must be strictly greater than zero)]

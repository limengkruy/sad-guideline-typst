=== Example 3: Invalid Negative Tax Amount and Unrecognized Payment Mode (`example3.json`)
#strong[Scenario (Invalid Data):] An invalid payload containing an empty #strong[Item Tax Assessment Grid] `[]`, a negative #strong[Total Item Taxes Payable (KHR)] `-50000`, and an invalid #strong[Item Taxes Mode of Payment] `"99"`.

- #strong[Item Tax Assessment Grid:] `[]` #emph[\(Invalid)]
- #strong[Total Item Taxes Payable (KHR):] `-50000` #emph[\(Invalid --- tax payable cannot be negative)]
- #strong[Item Taxes Mode of Payment:] `99` #emph[\(Invalid payment mode code)]

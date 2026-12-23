=== Example 3: Invalid Unregistered Bank Account String Rejected by ASYCUDA World (`example3.json`)
#strong[Scenario (Invalid Input):] A declarant mistakenly types a commercial bank IBAN/account string `"ABA-000123456789-USD"` into #strong[Deferred / Prepayment Account Reference] instead of leaving Box 48 blank `""` for standard `e-Payment` or selecting a valid GDCE prepayment code. ASYCUDA World rejects the declaration because the code does not exist in `ACC.TAB`.

- #strong[Deferred / Prepayment Account Reference:] `ABA-000123456789-USD` #emph[\(Invalid --- not a registered GDCE prepayment/deferred account in `ACC.TAB`)]

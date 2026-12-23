=== Example 1: Standard `CIF` Sea Freight Import (`example1.json`)
#strong[Scenario:] A Cambodian trading company imports a container of industrial machinery parts at Sihanoukville Autonomous Port (`KHSHV`).

- #strong[Box 20 (`Incoterms Code`):] `CIF`
- #strong[Box 22 (`Invoice Currency Code`):] `USD`
- #strong[Box 23 (`Exchange Rate`):] `4,100 KHR/USD`
- #strong[Box 42 (`Item Commercial Price (Foreign Currency)`):] `25,000.00 USD` (already includes ocean freight and marine insurance to Sihanoukville)
- #strong[Box 45 (`Valuation Adjustment Factor`):] `1.000`
- #strong[Calculation:] $upright("25,000.00 USD") times 4\,100 upright(" KHR/USD") = 102\,500\,000 upright(" KHR")$
- #strong[Dutiable Customs Value (KHR):] `102500000`

#strong[Why this is correct:] Because the invoice is already `CIF Sihanoukville` with no further valuation additions or deductions, ASYCUDA World multiplies `25,000 USD` by `4,100 KHR` to populate `102500000` (`102,500,000 KHR`) in Box 46.

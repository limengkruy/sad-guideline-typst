=== Example 2: `FOB` Import With Apportioned Freight and Insurance (`example2.json`)
#strong[Scenario:] An electronics distributor imports a consignment of laptop computers on `FOB Shenzhen` terms:

- #strong[Box 20 (`Incoterms Code`):] `FOB`
- #strong[Box 23 (`Exchange Rate`):] `4,085 KHR/USD`
- #strong[Box 42 (`Item Commercial Price (Foreign Currency)`):] `18,000.00 USD` ($times 4\,085 = 73\,530\,000 upright(" KHR")$)
- #strong[Apportioned External Freight (from Valuation Note):] `650.00 USD` ($times 4\,085 = 2\,655\,250 upright(" KHR")$)
- #strong[Apportioned Insurance (from Valuation Note):] `100.00 USD` ($times 4\,085 = 408\,500 upright(" KHR")$)
- #strong[Calculation:] $73\,530\,000 + 2\,655\,250 + 408\,500 = 76\,593\,750 upright(" KHR")$
- #strong[Dutiable Customs Value (KHR):] `76593750`

#strong[Why this is correct:] For an `FOB` import, ASYCUDA World automatically adds the item's share of external freight (`2,655,250 KHR`) and insurance (`408,500 KHR`) from the Valuation Note to the `FOB` invoice value (`73,530,000 KHR`) to arrive at the statutory `CIF` #strong[Dutiable Customs Value (KHR)] of `76593750`.

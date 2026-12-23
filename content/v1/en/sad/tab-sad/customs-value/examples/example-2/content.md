### Example 2: `FOB` Import With Apportioned Freight and Insurance (`example2.json`)

**Scenario:** An electronics distributor imports a consignment of laptop computers on `FOB Shenzhen` terms:
- **Box 20 (`Incoterms Code`):** `FOB`
- **Box 23 (`Exchange Rate`):** `4,085 KHR/USD`
- **Box 42 (`Item Commercial Price (Foreign Currency)`):** `18,000.00 USD` ($\times 4,085 = 73,530,000\text{ KHR}$)
- **Apportioned External Freight (from Valuation Note):** `650.00 USD` ($\times 4,085 = 2,655,250\text{ KHR}$)
- **Apportioned Insurance (from Valuation Note):** `100.00 USD` ($\times 4,085 = 408,500\text{ KHR}$)
- **Calculation:** $73,530,000 + 2,655,250 + 408,500 = 76,593,750\text{ KHR}$
- **Dutiable Customs Value (KHR):** `76593750`

**Why this is correct:** For an `FOB` import, ASYCUDA World automatically adds the item's share of external freight (`2,655,250 KHR`) and insurance (`408,500 KHR`) from the Valuation Note to the `FOB` invoice value (`73,530,000 KHR`) to arrive at the statutory `CIF` **Dutiable Customs Value (KHR)** of `76593750`.

### Example 1: Standard `CIF` Sea Freight Import (`example1.json`)

**Scenario:** A Cambodian trading company imports a container of industrial machinery parts at Sihanoukville Autonomous Port (`KHSHV`).
- **Box 20 (`Incoterms Code`):** `CIF`
- **Box 22 (`Invoice Currency Code`):** `USD`
- **Box 23 (`Exchange Rate`):** `4,100 KHR/USD`
- **Box 42 (`Item Commercial Price (Foreign Currency)`):** `25,000.00 USD` (already includes ocean freight and marine insurance to Sihanoukville)
- **Box 45 (`Valuation Adjustment Factor`):** `1.000`
- **Calculation:** $\text{25,000.00 USD} \times 4,100\text{ KHR/USD} = 102,500,000\text{ KHR}$
- **Dutiable Customs Value (KHR):** `102500000`

**Why this is correct:** Because the invoice is already `CIF Sihanoukville` with no further valuation additions or deductions, ASYCUDA World multiplies `25,000 USD` by `4,100 KHR` to populate `102500000` (`102,500,000 KHR`) in Box 46.

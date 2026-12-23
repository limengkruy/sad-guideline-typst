=== Example 3: Outright Export of Milled Rice on `FOB` Terms (`example3.json`)
#strong[Scenario:] A Cambodian rice exporter ships `100 metric tons` of fragrant milled rice (`HS 10063040`) from Phnom Penh Autonomous Port under `EX 1` (`CPC 1000 000`) on `FOB` terms:

- #strong[Box 20 (`Incoterms Code`):] `FOB`
- #strong[Box 22 (`Invoice Currency Code`):] `USD`
- #strong[Box 23 (`Exchange Rate`):] `4,090 KHR/USD`
- #strong[Box 42 (`Item Commercial Price (Foreign Currency)`):] `68,000.00 USD`
- #strong[Calculation:] $upright("68,000.00 USD") times 4\,090 upright(" KHR/USD") = 278\,120\,000 upright(" KHR")$
- #strong[Dutiable Customs Value (KHR):] `278120000`

#strong[Why this is correct:] Even though milled rice exports are exempt from Export Duty (`0%`), ASYCUDA World calculates and records the `FOB` statistical value in Khmer Riel (`278,120,000 KHR`) in Box 46 for official national export statistics.

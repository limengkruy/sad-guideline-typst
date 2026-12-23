Box 41 (**41 - Supplementary Units**) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system captures the standard statistical measurement unit and corresponding physical quantity required by the **Cambodia Customs Tariff (AHTN 2022)** for the commodity classified in Box 33 (**33 - Commodity Code (HS)**), whenever that tariff line requires a unit of measure other than—or in addition to—net mass in kilograms (`KGM` in Box 38).

### Sub-fields Overview

1. **Supplementary Unit Code** (`text`):
   - The standard WCO/UNECE statistical unit code automatically populated by ASYCUDA World based on the 8-digit HS code entered in Box 33 (e.g., `U` / `NMB` for number of units/items/pieces, `LTR` for liters, `MTK` for square meters, `PR` / `2U` for pairs, `KWH` for kilowatt-hours, or `CTM` for carats).
2. **Supplementary Unit Quantity** (`number`):
   - The numeric quantity of the declared item expressed in the unit specified by **Supplementary Unit Code** (e.g., `500` units of laptops, `1` motor vehicle, or `25000.0` liters of motor spirit).

### Purpose and Operational Role

- **Specific Duty & Additional Tax Calculation (`Box 47`):** Directly drives the calculation of volume-based or unit-based taxes (such as the Additional Tax `AT` in USD/Liter on petroleum products under Chapter 27).
- **Customs Valuation Database System (CVDS) Unit-Price Benchmarking (`tab-cvds`):** Enables ASYCUDA World's CVDS module and valuation officers to compute the declared **Unit Price** ($\text{Item Price in Box 42} \div \text{Supplementary Unit Quantity in Box 41}$) and compare it against reference valuation benchmarks (e.g., price per unit `U`, per liter `LTR`, or per pair `PR`).
- **National & International Trade Statistics:** Ensures compliance with WCO standard units of quantity for international trade statistics.

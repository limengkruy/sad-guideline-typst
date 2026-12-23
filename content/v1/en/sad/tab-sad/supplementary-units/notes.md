> [!IMPORTANT]
> **Role of Box 41 in Specific Tax Calculation and CVDS Valuation:**
> 1. **Specific Taxes (e.g., Additional Tax on Petroleum):** For petroleum products where an Additional Tax (`AT`) is levied as a fixed monetary amount per liter (e.g., USD `0.02` or `0.04` per liter), ASYCUDA World uses the volume declared in Box 41 / supplementary tax base to compute the tax liability in Box 47.
> 2. **CVDS Unit Valuation (`tab-cvds`):** For unit-priced goods (vehicles, motorcycles, phones, appliances, beverages, tiles), customs officers divide the declared invoice price (Box 42) by **Supplementary Unit Quantity** (Box 41) to verify whether the declared unit price aligns with GDCE's Customs Valuation Database System (`CVDS`).

### Additional Operational Guidance

1. **Incomplete or Unassembled Articles Classified as Complete Articles (GIR 2(a)):**
   - When unassembled or disassembled machines or vehicles (e.g., CKD/SKD kits classified as complete articles under General Interpretative Rule `2(a)`) are declared under a heading requiring `U` (Units), enter the number of **complete articles** that the kits assemble into in **Supplementary Unit Quantity**.
2. **Parts vs. Complete Units:**
   - Many HS subheadings for "Parts" (e.g., `8473.30.90` or `8708.99.80`) use `KGM` (kilograms) as their statistical unit rather than `U`. Always check whether **Supplementary Unit Code** is populated in Box 41 after entering Box 33.

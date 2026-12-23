**17 - Country of Destination** is validated against the declaration model, intermediate routing fields, and transport/commercial documents:

1. **Internal Consistency Between `Country of Destination Code (17a)` and `Country of Destination Name`:** **Country of Destination Name** must match the exact official country name mapped to the 2-letter ISO code selected in **Country of Destination Code (17a)** in the ASYCUDA World country table.
2. **Consistency with Box 1 (`1 - Declaration` - Import vs. Export):**
   - For standard import declarations into Cambodia (`IM 4`, `IM 5`, `IM 6`, `IM 7`), **Country of Destination Code (17a)** must be `"KH"`.
   - For outright export (`EX 1`), temporary export (`EX 2`), and re-export (`EX 3`) declarations, **Country of Destination Code (17a)** must be a foreign country code (not `"KH"`).
3. **Distinction from Box 10 (`10 - Country of Last Consignment / First Destination`) and Box 11 (`11 - Trading Country`):**
   - For exports transshipped via a third country, **10 - Country of Last Consignment / First Destination** records the first intermediate destination country (such as `SG` or `VN` where the feeder vessel discharges), whereas **Country of Destination Code (17a)** records the ultimate country of destination (such as `US` or `DE`).
   - When a foreign buyer in one country (**11 - Trading Country**) instructs the Cambodian exporter to ship goods directly to a distribution center in another country, **Country of Destination Code (17a)** reflects the physical destination country of the goods while Box 11 reflects the invoicing buyer's country.
4. **Alignment with Box 53 (`53 - Office of Destination (and Country)`) in Transit Declarations:** For international customs transit (`IM 8` / `TT`/`TR`), **Country of Destination Code (17a)** must align with the country of the destination customs office declared in Box 53.

=== Incoterms Code (Sub-box 1)
- #strong[Entry Method & Format:] Select the standard three-letter uppercase ICC Incoterms code (`text`, 3 uppercase alphabetic characters) from the ASYCUDA World dropdown list matching the delivery term stated on the Commercial Invoice.
- #strong[Common Values:]
  - `CIF` (Cost, Insurance and Freight), `CFR` (Cost and Freight), `FOB` (Free On Board), `FAS` (Free Alongside Ship) for sea and inland waterway transport.
  - `EXW` (Ex Works), `FCA` (Free Carrier), `CPT` (Carriage Paid To), `CIP` (Carriage and Insurance Paid To), `DAP` (Delivered at Place), `DPU` (Delivered at Place Unloaded), `DDP` (Delivered Duty Paid) for any mode or multimodal transport.
- #strong[Validation:] ASYCUDA World validates the code against the official Incoterms reference list and synchronizes it with the `Delivery Terms` field in the `Valuation Note` (`valuation-note-general-segment`).

=== Named Place of Delivery (Sub-box 2)
- #strong[Entry Method & Format:] Manually enter the specific port, airport, border station, or city named alongside the Incoterms code on the Commercial Invoice (`text`, e.g., `"Sihanoukville Port"`, `"Phnom Penh"`, `"Shanghai"`, or `"Bavet"`).
- #strong[Logical Consistency:]
  - For destination/arrival terms on imports (`CIF`, `CFR`, `CIP`, `CPT`, `DAP`, `DPU`, `DDP`), the named place is typically the Cambodian port of entry or inland destination (e.g., `"Sihanoukville"` or `"Phnom Penh"`).
  - For departure/shipment terms on imports (`EXW`, `FCA`, `FAS`, `FOB`), the named place is the foreign port of loading or supplier premises (e.g., `"Shenzhen"` or `"Laem Chabang"`).
  - For exports from Cambodia (`EX`---typically declared on `FOB` or `FCA` terms), the named place is the Cambodian port or place of dispatch (e.g., `"Sihanoukville"` or `"Phnom Penh"`).

=== Situation Code (Sub-box 3)
- #strong[Entry Method & Format:] Select the single-digit integer code (`number`) from the dropdown list indicating the geographical location of the #strong[Named Place of Delivery (Sub-box 2)]:
  - `1`: The named place of delivery is located #strong[inside the territory of Cambodia] (for example, `CIF Sihanoukville` on an import, or `FOB Sihanoukville` on an export).
  - `2`: The named place of delivery is located #strong[outside the territory of Cambodia] (for example, `FOB Shenzhen` or `EXW Bangkok` on an import, or `CIF Hamburg` on an export).

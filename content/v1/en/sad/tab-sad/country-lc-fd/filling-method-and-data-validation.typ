=== Country of Last Consignment / First Destination Code
Select the two-letter ISO 3166-1 alpha-2 country code (`text`, 2 uppercase alphabetic characters) from the ASYCUDA World dropdown list:

- #strong[For Import Declarations (`IM`):]
  - If the goods were shipped directly from the country of export to Cambodia without intermediate transshipment, select the same country code as Box 15 (`Country of Dispatch/Export Code`)---for example, `CN` for a direct shipment from China.
  - If the goods were transshipped or reloaded in an intermediate country en route to Cambodia, select the ISO code of that last intermediate country from which the goods were dispatched to Cambodia (for example, `SG` if goods exported from Japan were transshipped on a feeder vessel in Singapore to Sihanoukville, or `VN` if transshipped via Cai Mep/Cat Lai to Phnom Penh).
- #strong[For Export Declarations (`EX`):]
  - Select the ISO code of the first foreign country to which the goods are transported upon leaving Cambodia (which matches Box 17 `Country of Destination Code` for direct exports, or identifies the intermediate transit/transshipment hub if routed through a third country).
- #strong[Validation:] ASYCUDA World validates the entry against the official ISO 3166-1 alpha-2 country reference table. On import declarations into Cambodia, `KH` is not a valid country of last foreign consignment; similarly, on export declarations from Cambodia, `KH` cannot be the foreign country of first destination.

=== Regional / State Code
Leave #strong[Regional / State Code] blank (`""`) for standard import and export declarations unless a specific regional, state, or provincial sub-code is applicable and active in the ASYCUDA World reference list for the selected country.

Box 34 (#strong[34 - Country of Origin Code]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system identifies the specific country of origin at the #strong[individual item level] in accordance with preferential or non-preferential Rules of Origin (RoO).

=== Sub-fields Overview
+ #strong[Country of Origin Code (34a)] (`text`):
  - The mandatory 2-letter ISO 3166-1 alpha-2 country code identifying the country in which the specific item was wholly obtained, produced, or underwent its last substantial transformation (e.g., `CN` for China, `TH` for Thailand, `VN` for Vietnam, `JP` for Japan, or `KH` for Cambodia on export/re-import declarations).
+ #strong[Origin Region Code] (`text`):
  - Sub-box 34b reserved for a regional or provincial origin sub-code within the country of origin when required by specific statistical or regulatory measures (typically left blank `""` in standard declarations).

=== Purpose and Operational Role
- #strong[Preferential Tariff Determination:] Directly governs eligibility for preferential customs duty rates under Free Trade Agreements (FTAs) declared in Box 36 (#strong[36 - Tariff Preference]), such as `ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`, and `AHKFTA`.
- #strong[Item-Level Granularity for Multi-Origin Consignments:] While Box 16 (#strong[16 - Country of Origin]) in the General Segment displays `"M"` (`Multiple`) when an invoice contains items from different countries of origin, Box 34 (#strong[Country of Origin Code (34a)]) records the exact 2-letter country code for each individual item line.
- #strong[Trade Statistics & Trade Remedy Controls:] Supports bilateral trade statistics by true origin (distinct from the country of dispatch/export in Box 15) and enforces origin-specific sanitary, phytosanitary, or trade defense measures.

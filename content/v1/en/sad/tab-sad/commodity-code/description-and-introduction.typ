Box 33 (#strong[33 - Commodity Code (HS)]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system records the tariff classification code of each declared goods item in accordance with the #strong[Cambodia Customs Tariff] (based on the WCO Harmonized Commodity Description and Coding System (#strong[HS]) and the ASEAN Harmonized Tariff Nomenclature (#strong[AHTN])).

=== Sub-fields Overview
+ #strong[HS Commodity Code (8-digit)] (`text`):
  - The mandatory 8-digit AHTN / Cambodia Customs Tariff code identifying the tariff subheading of the goods (comprising the 2-digit HS Chapter, 4-digit HS Heading, 6-digit WCO HS Subheading, and 2-digit ASEAN AHTN subheading, e.g., `84713020` for laptops or `87032361` for passenger motor vehicles).
+ #strong[National Precision Code 2] (`text`):
  - A 2-digit national tariff extension code (typically `00` when no national sub-division applies, or `01`, `02`, etc. when national tariff lines differentiate specific tax rates, vehicle age/cylinder tiers, or special tax rates under the same 8-digit AHTN code).
+ #strong[National Precision Code 3] (`text`):
  - Additional national precision sub-code used in ASYCUDA World for supplementary national tariff, statistical, or regulatory differentiation when applicable.
+ #strong[National Precision Code 4] (`text`):
  - Fourth-level national precision sub-code reserved for specialized fiscal or regulatory sub-classifications.
+ #strong[National Precision Code 5] (`text`):
  - Fifth-level national precision sub-code reserved for additional administrative or control classification parameters.

=== Purpose and Operational Role
- #strong[Duty and Tax Assessment:] Determines the applicable rates of Customs Duty (`CD`), Special Tax (`ST`), Value Added Tax (`VAT`), Export Duty (`ED`), and Additional Tax (`AT`) in Box 47 (#strong[47 - Calculation of Taxes]).
- #strong[Non-Tariff Measures (NTMs) & Prohibitions/Restrictions:] Triggers automated regulatory controls under the Sub-Decree on Prohibited and Restricted Goods, verifying required import/export licenses, SPS certificates, or permits in Box 44 (#strong[44 - Additional Information / Documents]).
- #strong[Preferential Tariff Eligibility:] Works in conjunction with Box 34 (#strong[34 - Country of Origin Code]) and Box 36 (#strong[36 - Tariff Preference]) to determine preferential duty rates under ATIGA, ACFTA, RCEP, CCFTA, and CKFTA.

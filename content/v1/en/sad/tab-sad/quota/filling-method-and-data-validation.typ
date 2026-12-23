== Step-by-Step Filling Method
=== Quota Reference Code
+ #strong[Determine Quota Applicability:]
  - Before completing Box 39 for an item line, verify whether the 8-digit HS code in Box 33 (`HS Commodity Code (8-digit)`), the Country of Origin in Box 34 (`Country of Origin Code (34a)`), and the Customs Procedure in Box 37 (`Extended Procedure Code (4-digit)` / `National Procedure Code (3-digit)`) are subject to an active tariff-rate quota or quantitative quota in ASYCUDA World.
+ #strong[Standard Non-Quota Goods:]
  - If the item is imported under standard MFN duties, standard non-quota FTA preferences (e.g., standard `ATIGA`, `ACFTA`, `RCEP` tariff lines without a quantitative TRQ cap), or standard QIP/investment exemptions handled via Box 37 and Box 44, #strong[leave the field completely blank (`""`)].
+ #strong[Quota-Regulated Goods:]
  - If the item is cleared under an active tariff quota or quantitative allocation configured in ASYCUDA World, enter the exact alphanumeric #strong[Quota Reference Code] (order number / allocation code) issued by GDCE or specified in the customs tariff schedule (for example, `Q-TRQ-2025-01`, `QUOTA-HFC-2025`, or the specific 5- to 15-character ASYCUDA quota code).
  - You may use the ASYCUDA World lookup key (`F4` or reference list) within Box 39 to select the active quota code associated with the declared HS code and importer/exporter TIN.

== Data Format and Technical Validation Rules
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Attribute], [Specification],),
    table.hline(),
    [#strong[Field Label (EN)]], [`Quota Reference Code`],
    [#strong[Field Label (KH)]], [`កូដយោងកូតាពន្ធគយ`],
    [#strong[Data Type]], [Alphanumeric string (`A-Z`, `0-9`, `-`) or empty string (`""`)],
    [#strong[Maximum Length]], [Up to 15 characters (depending on the ASYCUDA World quota reference table configuration)],
    [#strong[Case Sensitivity]], [Uppercase alphanumeric characters only],
    [#strong[Default Value]], [Empty (`""`)],
  )]
  , kind: table
  )

=== System Validation Checks Performed by ASYCUDA World
When a non-empty value is entered into #strong[Quota Reference Code], ASYCUDA World executes the following automated checks:

+ #strong[Existence Check:] The entered code must exist in the ASYCUDA World Quota Reference database (`MODBRK` / Tariff Quota table).
+ #strong[Validity Period Check:] The declaration registration date must fall between the official `Start Date` and `Expiry Date` of the referenced quota.
+ #strong[Beneficiary TIN Check (for Enterprise-Specific Quotas):] If the quota is allocated to a specific company, the TIN declared in Box 8 (`Importer Identification Number (TIN)` for imports) or Box 2 (`Exporter Identification Number (TIN)` for exports) must match the authorized beneficiary TIN on the quota record.
+ #strong[Available Balance Check:] The quantity declared in Box 38 (`Net Mass (kg)`) or Box 41 (`Supplementary Units`)---or the value in Box 46 (`Statistical Value`) depending on the quota measurement unit---must not exceed the remaining unutilized balance of the quota.

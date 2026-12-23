#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering a 6-digit WCO HS code or a 10-digit foreign tariff code]], [Declarant copies a 6-digit HS code (`847130`) or a 10-digit foreign export code (`8471302000`) from the foreign supplier's invoice into #strong[HS Commodity Code (8-digit)], causing an immediate validation error in ASYCUDA World.], [Always classify goods using the #strong[8-digit Cambodia Customs Tariff (AHTN 2022)] in #strong[HS Commodity Code (8-digit)] and enter the 2-digit national sub-code in #strong[National Precision Code 2].],
    [#strong[\2. Including dots or spaces in HS Commodity Code (8-digit)]], [Declarant enters `8471.30.20` instead of `84713020`, which fails the 8-digit numeric format check.], [Enter only the 8 continuous digits without dots, hyphens, or spaces (`84713020`).],
    [#strong[\3. Using an obsolete AHTN 2017 code repealed in AHTN 2022]], [Declarant reuses an old template containing an AHTN 2017 subheading that was split, merged, or renumbered in the Cambodia Customs Tariff 2022/2023.], [Always verify the code against the active ASYCUDA World tariff table (`F9`) and the current Cambodia Customs Tariff Book (AHTN 2022).],
    [#strong[\4. Misclassification to evade higher Customs Duty (`CD`) or Special Tax (`ST`)]], [Declarant classifies finished consumer electronics or specific motor vehicle models under a generic "parts" or lower-tax heading without meeting the legal Section/Chapter Notes or GIRs.], [Apply the General Interpretative Rules (GIRs 1--6) strictly. Where classification is complex or uncertain, apply to GDCE for a formal #strong[Advance Ruling on Tariff Classification] prior to importation.],
    [#strong[\5. Leaving National Precision Code 2 blank]], [Declarant enters the 8-digit HS code in #strong[HS Commodity Code (8-digit)] but leaves #strong[National Precision Code 2] empty `""`.], [Always enter `00` (or the applicable 2-digit precision code `01`, `02`, etc.) in #strong[National Precision Code 2].],
  )]
  , kind: table
  )

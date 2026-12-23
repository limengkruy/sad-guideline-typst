Because #strong[Box 46 (Customs / Statistical Value (KHR))] contains a calculated monetary value in Khmer Riel (`KHR`) rather than a categorical lookup code, declarants must understand the statutory valuation bases and currency rounding rules applied by ASYCUDA World.

== Statutory Valuation Basis by Customs Regime
=== Dutiable Customs Value (KHR)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Regime Type], [Box 1 Declaration Code], [Statutory Valuation Basis in Box 46], [Formula Components Included in Box 46 (`KHR`)],),
    table.hline(),
    [#strong[Importation]], [`IM 4`, `IM 5`, `IM 6`, `IM 7`, `IM 9`], [#strong[CIF (Cost, Insurance, and Freight)] at the first point of entry into Cambodia], [$upright("Invoice Price (KHR)") + upright("International Freight to Cambodian Border (KHR)") + upright("Marine/Transit Insurance (KHR)") + upright("Loading/Handling/Royalties/Assists (KHR)") - upright("Allowable Post-Importation Deductions (KHR)")$],
    [#strong[Exportation]], [`EX 1`, `EX 2`, `EX 3`], [#strong[FOB (Free On Board / Frontier)] at the point of exit from Cambodia], [$upright("Ex-Works / Invoice Price (KHR)") + upright("Inland Freight & Export Loading up to Cambodian Border/Port (KHR)")$ (excluding international ocean/air freight beyond Cambodia)],
    [#strong[Transit]], [`TR 8`], [#strong[CIF Statistical Value]], [$upright("Invoice Price (KHR)") + upright("Freight & Insurance to Border (KHR)")$ (used to compute transit bond/guarantee liability)],
  )]
  , kind: table
  )

== Statutory Default Insurance and Freight Rules (When Actual Documents Are Unavailable)
Under #strong[Prakas No. 387 MEF.CD] and GDCE customs valuation guidelines:

- #strong[Actual Cost Priority:] Declarants must declare the actual freight paid (per Bill of Lading / Air Waybill / Freight Invoice) and actual insurance premium paid (per Marine/Cargo Insurance Policy).
- #strong[Non-Commercial / Missing Insurance Policy:] Where imported goods are not insured or the importer cannot produce an insurance policy/certificate at clearance, customs valuation rules require adding a statutory estimated insurance rate (or the rate specified in the Valuation Note) to the `C&F` value so that #strong[Dutiable Customs Value (KHR)] in Box 46 reflects a complete `CIF` basis.
- #strong[KHR Rounding Rule:] In ASYCUDA World Cambodia, #strong[Dutiable Customs Value (KHR)] in Box 46 is rounded to the nearest whole Khmer Riel (`KHR`) in accordance with MEF accounting standards.

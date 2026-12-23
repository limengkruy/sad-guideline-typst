== Mandatory Auto-Calculation Across All Regimes
In #strong[ASYCUDA World], #strong[Box 46 (Customs / Statistical Value (KHR))] is #strong[mandatory for every item line on every SAD], regardless of whether the declaration is an import, export, transit, or suspense regime, and regardless of whether duties and taxes are payable or exempted.

=== Dutiable Customs Value (KHR)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Declaration Regime], [Filling Status], [Valuation Basis and System Behavior],),
    table.hline(),
    [#strong[All Import Regimes (`IM 4`, `IM 5`, `IM 6`, `IM 7`, `IM 9`)]], [#strong[Mandatory (System-Calculated)]], [Automatically calculated by ASYCUDA World on a #strong[CIF (Cost, Insurance, and Freight)] basis in Khmer Riel (`KHR`) at the Cambodian border/port of entry, based on Box 42 (`Item Commercial Price`), Box 23 (`Exchange Rate`), Box 20 (`Delivery Terms`), Box 45 (`Valuation Adjustment Factor`), and the #strong[Valuation Note] (`tab-valuation-note`).],
    [#strong[All Export Regimes (`EX 1`, `EX 2`, `EX 3`)]], [#strong[Mandatory (System-Calculated)]], [Automatically calculated by ASYCUDA World on an #strong[FOB (Free On Board / Free Carrier at Frontier)] basis in Khmer Riel (`KHR`) at the Cambodian point of exit.],
    [#strong[Customs Transit (`TR 8`)]], [#strong[Mandatory (System-Calculated)]], [Automatically calculated in `KHR` from the declared invoice value and exchange rate to establish the customs guarantee coverage required for goods in transit across Cambodian territory.],
    [#strong[Customs Valuation Adjustment by Officer (`CVDS` / Method 2--6)]], [#strong[System-Recalculated Upon Valuation Update]], [When a customs officer or declarant adjusts the unit value or adds a valuation uplift in the #strong[Valuation Note] (`tab-valuation-note`) or #strong[CVDS Tab] (`tab-cvds`), ASYCUDA World automatically recalculates #strong[Dutiable Customs Value (KHR)] in Box 46.],
  )]
  , kind: table
  )

== Important Rule for Declarants
- #strong[Read-Only / System-Computed Field:] In standard ASYCUDA World operations, declarants #strong[do not manually type] a number directly into Box 46. Instead, declarants enter the foreign-currency invoice price in Box 42 (`Item Commercial Price (Foreign Currency)`) and the freight/insurance/ancillary costs in the #strong[Valuation Note] (`tab-valuation-note`). ASYCUDA World then computes and populates #strong[Dutiable Customs Value (KHR)] automatically.
- #strong[Must Always Be Greater Than Zero (`> 0`):] A SAD cannot be registered or assessed if #strong[Dutiable Customs Value (KHR)] in Box 46 is `0` or negative. Even for free-of-charge commercial samples, warranty replacements, or humanitarian donations, a fair customs value (`CIF` in `KHR`) must be declared in Box 42 so that Box 46 reflects the true dutiable/statistical value.

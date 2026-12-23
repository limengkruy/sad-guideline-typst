Box `12 - Value Details` does not use a standalone dropdown code list; #strong[Total Value Adjustments (KHR)] is always expressed as a numerical monetary amount in Cambodian Riel (`KHR`, ISO 4217 currency code). However, its calculation depends directly on the Incoterm codes selected in `20 - Delivery Terms (Incoterms)` and the currency codes (`USD`, `KHR`, `EUR`, `CNY`, `THB`, etc.) entered in the #strong[Valuation Note] tab:

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Delivery Term Code (`Box 20`)], [Valuation Impact on #strong[Total Value Adjustments (KHR)] (`Box 12`)],),
    table.hline(),
    [`EXW` / `FCA`], [Requires addition of inland export transport/loading, external freight, and insurance in the #strong[Valuation Note] (`Box 12 > 0`).],
    [`FOB` / `FAS`], [Requires addition of external freight and cargo insurance in the #strong[Valuation Note] (`Box 12 > 0`).],
    [`CFR` / `CPT`], [External freight is already included in the invoice; requires addition of cargo insurance in the #strong[Valuation Note] (`Box 12 > 0`).],
    [`CIF` / `CIP`], [Freight and insurance up to the port/place of entry are already included in the invoice; #strong[Total Value Adjustments (KHR)] is `0` unless supplementary dutiable additions (e.g., royalties, assists) or allowable deductions apply.],
    [`DAP` / `DDP`], [Includes post-importation delivery costs; may result in `0` or a negative net adjustment in #strong[Total Value Adjustments (KHR)] if verified post-entry inland transport or duties are deducted in the #strong[Valuation Note].],
  )]
  , kind: table
  )

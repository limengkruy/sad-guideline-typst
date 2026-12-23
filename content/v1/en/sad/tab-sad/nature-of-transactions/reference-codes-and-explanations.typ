#strong[24 - Nature of Transaction] uses a two-digit hierarchical classification system aligned with international SAD standards and Prakas No. 1447 MEF.BK (Appendix A), split across #strong[Primary Transaction Code (Sub-box 1)] and #strong[Secondary Transaction Code (Sub-box 2)].

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([#strong[Primary Transaction Code (Sub-box 1)]], [#strong[Secondary Transaction Code (Sub-box 2)]], [Meaning & Typical Transaction Scope],),
    table.hline(),
    [`1`], [`0` (or `1`--`9`)], [#strong[Transactions involving actual or intended transfer of ownership against compensation:] Outright purchase/sale (`1`/`1` or `1`/`0`), supply for sale on approval or consignment, barter/compensation in kind, or financial leasing (`hire-purchase`).],
    [`2`], [`0` (or `1`--`3`)], [#strong[Return of goods and free-of-charge replacement:] Return of previously exported/imported goods (`2`/`1`), replacement for returned goods (`2`/`2`), or replacement (e.g., under warranty) for goods not being returned (`2`/`3`).],
    [`3`], [`0` (or `1`--`4`)], [#strong[Transactions (not temporary) involving transfer of ownership without financial compensation:] Humanitarian aid, government or NGO donations, gifts, and free-of-charge commercial samples.],
    [`4`], [`0` (or `1`--`2`)], [#strong[Operations with a view to processing under contract (`CMT`) or repair (without transfer of ownership):] Goods imported for inward processing / garment `Cut-Make-Trim` (`CMT`) or sent abroad for repair against payment.],
    [`5`], [`0` (or `1`--`2`)], [#strong[Operations following processing under contract (`CMT`) or repair:] Return or export of finished/repaired goods after contract processing (`4`).],
    [`6`], [`0` (or `1`--`2`)], [#strong[Transactions involving no transfer of ownership (temporary movements):] Operational rental, loan, or temporary lease of machinery/equipment (typically under `IM 5` / `EX 2`).],
    [`9`], [`0`], [#strong[Other transactions:] Transactions not elsewhere classified in categories `1` through `8`.],
  )]
  , kind: table
  )

#emph[Note: Declarants must select the active single-digit codes configured in the current GDCE ASYCUDA World reference dropdown for Sub-box 1 and Sub-box 2.]

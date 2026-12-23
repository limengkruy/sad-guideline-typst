== Default System Behavior vs. Specific Adjustment Scenarios
In #strong[ASYCUDA World], #strong[Box 45 (Valuation Adjustment)] is managed in conjunction with the #strong[Valuation Note] tab:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Declaration Scenario], [Box 45 Status], [Required / Default Value],),
    table.hline(),
    [#strong[Standard Commercial Import (`IM`) with CIF or Apportioned Freight/Insurance]], [#strong[Auto-Populated Default]], [Defaults to `1` (`1.000`). Do not overwrite unless instructed by a specific GDCE valuation ruling.],
    [#strong[Import Subject to a Multiplicative Valuation Uplift / Ruling Factor]], [#strong[Conditionally Updated]], [Reflects the exact decimal adjustment coefficient (e.g., `1.05` for a 5% multiplicative uplift factor or `1.125` for a 12.5% adjustment factor) when configured via the #strong[Valuation Note] or by customs valuation officers.],
    [#strong[Outright Export Declarations (`EX`) & Transit (`TR`)]], [#strong[Auto-Populated Default]], [Defaults to `1` (`1.000`).],
  )]
  , kind: table
  )

#divider()

== Field-Specific Conditions
=== Valuation Adjustment Factor
+ #strong[Preserve the Default `1` (`1.000`) for Standard Declarations]: Declarants should leave `Valuation Adjustment Factor` at its system default of `1` (`1.000`) whenever standard freight, insurance, and other additions are itemized in the #strong[Valuation Note] tab.
+ #strong[Distinction Between Box 45 Multiplier and Valuation Note Freight/Insurance Fields]: Standard additions for international freight, insurance, and local loading/handling under #strong[Box 20 (Delivery Terms)] are entered in the dedicated freight/insurance fields of the #strong[Valuation Note] tab---#strong[not] by manually changing `Valuation Adjustment Factor` in Box 45 unless specifically instructed by GDCE.

#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([\#], [Common Error], [Why It Happens], [System / Audit Impact], [Correct Practice],),
    table.hline(),
    [#strong[1]], [#strong[Entering Freight or Insurance Monetary Amounts Directly Into Box 45]], [Declarant mistakenly types `1500` (USD 1,500 ocean freight) into `Valuation Adjustment Factor` instead of the #strong[Valuation Note] freight field.], [Multiplies the item's invoice value by `1,500x` in #strong[Box 46], generating an astronomically inflated customs value and tax assessment.], [Always keep #strong[Box 45] at `1` (`1.000`) for standard declarations and enter freight, insurance, and other charges in the #strong[Valuation Note] tab.],
    [#strong[2]], [#strong[Entering `0` in `Valuation Adjustment Factor` When No Adjustment Applies]], [Declarant assumes `"no adjustment"` means `0` rather than a multiplier of `1` (`1.000`).], [Multiplying by `0` either triggers a hard validation error or zeroes out the base value calculation.], [Remember that Box 45 is a #strong[multiplier coefficient]: `"no adjustment"` is always `1` (`1.000`).],
    [#strong[3]], [#strong[Entering a Percentage Number (`5`) Instead of a Decimal Coefficient (`1.05`)]], [Declarant intends to apply a 5% uplift factor and enters `5` instead of `1.05`.], [Multiplies the item value by `500%` (`5x`) instead of `105%` (`1.05x`).], [Express any percentage uplift $p %$ as the decimal multiplier $1 + p / 100$ (e.g., 5% uplift = `1.05`).],
    [#strong[4]], [#strong[Modifying Box 45 Without Supporting Explanation in Box 44 / Valuation Note]], [Changing `Valuation Adjustment Factor` from `1` without referencing a GDCE Advance Ruling or valuation agreement in #strong[Box 44].], [Triggers an immediate query from the verifying customs officer during documentary check.], [Only modify Box 45 from its default `1` when authorized by a specific valuation ruling or instruction, and cite the reference in #strong[Box 44].],
    [#strong[5]], [#strong[Double-Counting Royalties or Uplifts in Both Box 45 and the Valuation Note]], [Declaring a 5% royalty uplift via `1.05` in Box 45 while simultaneously entering the same royalty amount in the #strong[Valuation Note] tab.], [Overstates the dutiable customs value in #strong[Box 46] and results in overpayment of duties and taxes.], [Apply a valuation addition either in the #strong[Valuation Note] tab (standard practice) or via the Box 45 adjustment coefficient---never both.],
  )]
  , kind: table
  )

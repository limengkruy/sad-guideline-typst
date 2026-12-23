#strong[Box 46 (Customs / Statistical Value (KHR))] sits at the intersection of the SAD's commercial invoice fields, the Valuation Note, the Customs Valuation Database System (`CVDS`), and the tax calculation grid.

== Key Cross-Field Validation Matrix
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related SAD Box / Tab], [Related Field Title], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[Box 42 --- Item Price]], [`Item Commercial Price (Foreign Currency)`], [Box 42 is the primary input for Box 46. If Box 42 is `0` or missing, Box 46 cannot be calculated and ASYCUDA World blocks registration.],
    [#strong[Box 22 & Box 23 --- Currency & Exchange Rate]], [`Invoice Currency Code` & `Exchange Rate`], [ASYCUDA World multiplies the foreign-currency amount in Box 42 by the official GDCE `KHR` exchange rate in Box 23 (`Exchange Rate`) before adding `KHR`-converted freight and insurance.],
    [#strong[Box 20 --- Delivery Terms]], [`Incoterms Code`], [For imports under `FOB`, `EXW`, or `FCA`, #strong[Dutiable Customs Value (KHR)] in Box 46 #strong[must be strictly greater than] `(Box 42 × Box 23)` because international freight and insurance to the Cambodian border must be added to reach the statutory `CIF` value. For `CIF` or `CIP` imports without further adjustments, `Box 46 = Box 42 × Box 23`.],
    [#strong[Box 45 --- Valuation Adjustment]], [`Valuation Adjustment Factor`], [Any multiplicative adjustment factor in Box 45 (default `1.000`) scales the item invoice value during the calculation of Box 46.],
    [#strong[Valuation Note Tab (`tab-valuation-note`)]], [Item & Header Valuation Elements], [The item-level CIF/FOB total in `tab-valuation-note-item` must equal #strong[Dutiable Customs Value (KHR)] in Box 46 to the exact Riel.],
    [#strong[CVDS Tab (`tab-cvds`) & Box 41 (`Supplementary Units`) / Box 38 (`Net Mass (kg)`)]], [Unit Customs Value Check], [ASYCUDA World divides #strong[Dutiable Customs Value (KHR)] (or its USD equivalent) by the quantity in Box 38 (`Net Mass (kg)`) or Box 41 (`Supplementary Unit Quantity`) and compares the resulting unit price against the GDCE reference value in `tab-cvds`.],
    [#strong[Box 47 --- Calculation of Taxes]], [`Item Tax Assessment Grid` (`Tax Base`)], [For all ad valorem duties (`COP`), the `Tax Base` in Box 47 is populated directly from #strong[Dutiable Customs Value (KHR)] in Box 46.],
  )]
  , kind: table
  )

ASYCUDAWorld enforces strict mathematical and procedural cross-checks between the #strong[SAD - Valuation Note - General Segment], the main SAD Header (#strong[Boxes 20, 22, 23]), the Item Segments (#strong[Boxes 35, 42, 46]), and the #strong[Valuation Note - Item Segment].

#divider()

== 1. Synchronization with SAD Header Boxes (Boxes 20, 22, and 23)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[VNG-01]], [#strong[Total Invoice Amount (Foreign Currency)], #strong[Invoice Currency Code] ↔ #strong[Box 22]], [The invoice currency code and total invoice amount in foreign currency on the Valuation Note General Segment must be identical to the currency code and total amount declared in #strong[Box 22] of the SAD header.],
    [#strong[VNG-02]], [#strong[Invoice Exchange Rate] ↔ #strong[Box 23]], [The #strong[Invoice Exchange Rate] on the Valuation Note General Segment must match the official exchange rate populated in #strong[Box 23] for the registration date.],
    [#strong[VNG-03]], [#strong[Incoterms Code], #strong[Named Place of Delivery] ↔ #strong[Box 20]], [The #strong[Incoterms Code] and #strong[Named Place of Delivery] on the Valuation Note General Segment are directly synchronized with #strong[Box 20] (Delivery Terms) on the SAD header.],
  )]
  , kind: table
  )

#divider()

== 2. Incoterms® Cost-Element Consistency Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Incoterms Code (Box 20)], [Required Valuation Note Adjustments],),
    table.hline(),
    [#strong[VNG-04]], [`EXW` (Ex Works)], [Both #strong[External Freight Amount (Foreign Currency)] and #strong[Insurance Premium Amount (Foreign Currency)] must be declared (`> 0.00`), and origin inland pick-up / export loading charges must be declared in #strong[Other Costs / Additions (Foreign Currency)] (unless entered at the item level under Working Mode `0`).],
    [#strong[VNG-05]], [`FOB`, `FCA`, `FAS`], [Both #strong[External Freight Amount (Foreign Currency)] and #strong[Insurance Premium Amount (Foreign Currency)] must be declared (`> 0.00`) on the General Segment (or item level) to bring the value up to `CIF` at the Cambodian frontier/port.],
    [#strong[VNG-06]], [`CFR`, `CPT`], [International freight is already included in the invoice price, so #strong[External Freight Amount (Foreign Currency)] should be `0.00` (unless separate unbilled freight surcharges exist), while #strong[Insurance Premium Amount (Foreign Currency)] must be declared (`> 0.00`).],
    [#strong[VNG-07]], [`CIF`, `CIP`], [Both international freight and cargo insurance are already included in the invoice price. #strong[External Freight Amount (Foreign Currency)] and #strong[Insurance Premium Amount (Foreign Currency)] must be `0.00` unless supplementary unbilled charges apply.],
    [#strong[VNG-08]], [`DAP`, `DPU`, `DDP`], [Freight and insurance up to the named place are included in the invoice price. If the invoice includes post-importation inland transport inside Cambodia or Cambodian import duties/taxes that are separately itemized on the commercial invoice, those post-importation elements may be entered in #strong[Deductions Amount (Foreign Currency)] subject to customs verification.],
  )]
  , kind: table
  )

#divider()

== 3. Header-to-Item Aggregation & Apportionment Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Related Fields], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[VNG-09]], [#strong[Total Invoice Amount (Foreign Currency)] ↔ #strong[Box 42] / #strong[Item Invoice Price (Foreign Currency)]], [The #strong[Total Invoice Amount (Foreign Currency)] on the General Segment must equal the exact sum of #strong[Box 42] (`Item Price`) across all items in the declaration: $ upright("Total Invoice Amount") = sum_(i = 1)^n upright("Item Invoice Price")_i $],
    [#strong[VNG-10]], [#strong[Total Consignment Gross Mass (kg)] ↔ #strong[Box 35]], [The #strong[Total Consignment Gross Mass (kg)] on the General Segment must equal the exact sum of #strong[Box 35] (`Gross Mass`) across all items in the declaration: $ upright("Total Gross Mass") = sum_(i = 1)^n upright("Item Gross Mass")_i $],
    [#strong[VNG-11]], [#strong[Total Added Costs in KHR] ↔ Cost Adjustment Rows], [On the General Segment, #strong[Total Added Costs in KHR] must equal the net sum of the individual adjustment rows in KHR: $ upright("Total Added Costs in KHR") = upright("External Freight")_(upright("KHR")) + upright("Internal Freight")_(upright("KHR")) + upright("Insurance")_(upright("KHR")) + upright("Other Costs")_(upright("KHR")) - upright("Deductions")_(upright("KHR")) $],
    [#strong[VNG-12]], [#strong[Total CIF Customs Value in KHR] ↔ #strong[Valuation Note - Item Segment] / #strong[Box 46]], [The #strong[Total CIF Customs Value in KHR] on the General Segment must equal: $ upright("Total Invoice Amount in KHR") + upright("Total Added Costs in KHR") $ and must also equal the sum of #strong[Item CIF Customs Value in KHR] across all items (with any single-Riel rounding remainder absorbed on the final item).],
    [#strong[VNG-13]], [#strong[Calculation Working Mode] ↔ Item Apportionment], [When #strong[Calculation Working Mode] is `1` (apportionment by value), each item $i$ receives a share of header-level freight, insurance, other costs, and deductions proportional to $upright("Item Invoice Amount in KHR")_i / upright("Total Invoice Amount in KHR")$. When set to `2` (apportionment by weight/hybrid), weight-based freight components are apportioned proportional to $upright("Item Gross Mass")_i / upright("Total Consignment Gross Mass (kg)")$.],
  )]
  , kind: table
  )

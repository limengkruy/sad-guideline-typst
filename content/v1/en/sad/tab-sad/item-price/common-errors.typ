#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Sum of Box 42 across all items does not equal Box 22 (`Total Commercial Invoice Amount`)]], [Declarant makes a rounding error when grouping invoice lines or omits an invoice line, causing $sum upright("Box 42") eq.not upright("Box 22")$. ASYCUDA World blocks registration/assessment.], [Always reconcile the sum of #strong[Item Commercial Price (Foreign Currency)] across all item lines against Box 22 before validating the declaration.],
    [#strong[\2. Entering the unit price instead of the extended total line price in Box 42]], [Commercial invoice shows `500 Units × USD 450.00 = USD 225,000.00`, and the declarant enters `450.0` in #strong[Item Commercial Price (Foreign Currency)] instead of `225000.0`.], [Box 42 always requires the #strong[total extended price for the entire item line] ($upright("Unit Price") times upright("Quantity")$), never the single-unit price.],
    [#strong[\3. Entering Khmer Riel (`KHR`) in Box 42 when Box 22 is declared in `USD` (or vice versa)]], [Declarant manually multiplies the USD item price by the exchange rate and enters the `KHR` figure into Box 42 while Box 22 is set to `USD`.], [Always enter #strong[Item Commercial Price (Foreign Currency)] in the exact currency declared in Box 22 (`Invoice Currency Code (Sub-box 1)`). ASYCUDA World performs the `KHR` conversion automatically into Box 46.],
    [#strong[\4. Manually adding separate ocean freight into Box 42 on an `FOB` declaration]], [On an `FOB` invoice where ocean freight is billed on a separate freight invoice, the declarant adds the freight into Box 42 instead of entering it on the Valuation Note (`tab-valuation-note`).], [Keep Box 42 strictly equal to the commercial invoice price of the goods. Enter separate external freight and insurance charges in the #strong[Valuation Note (`tab-valuation-note`)].],
  )]
  , kind: table
  )

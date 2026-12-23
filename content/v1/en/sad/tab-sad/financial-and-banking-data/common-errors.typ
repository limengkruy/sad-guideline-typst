#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering customs tax payment receipt numbers in Box 28 instead of commercial trade finance references]], [Declarants confuse Box 28 (#strong[28 - Financial and Banking Data]) with Box B (#strong[B - Accounting Details]) and enter the GDCE e-Payment tax receipt number in #strong[Bank File / L/C Reference].], [Use Box 28 strictly for #strong[commercial payment of the traded goods] (`L/C` number, `T/T` reference). Customs duty/tax payment receipts are recorded in Box B (`accounting-details`).],
    [#strong[\2. Entering a text string instead of a numeric code in Terms of Payment Code]], [Declarant attempts to type `"TT"` or `"LC"` directly into #strong[Terms of Payment Code] (`number`), causing a data type validation error.], [Enter the numeric code (`1` for `L/C`, `2` for `T/T`, `3` for Cash) in #strong[Terms of Payment Code], and let #strong[Payment Terms Description] hold the text description.],
    [#strong[\3. Declaring `L/C` payment (`1`) without providing the `L/C` reference number]], [Declarant selects `1` (`Letter of Credit (L/C)`) in #strong[Terms of Payment Code] but leaves #strong[Bank File / L/C Reference] blank, even though the `L/C` number is printed on the Commercial Invoice and Bill of Lading.], [Whenever `Terms of Payment Code = 1`, always enter the exact Letter of Credit number in #strong[Bank File / L/C Reference].],
    [#strong[\4. Discrepancy between Commercial Invoice payment terms and Box 28]], [The commercial invoice states `"Payment by 100% T/T"`, but the declarant selects `3` (`Cash`) or `1` (`L/C`) in #strong[Terms of Payment Code].], [Verify the payment terms clause on the commercial invoice and sales contract before selecting #strong[Terms of Payment Code].],
  )]
  , kind: table
  )

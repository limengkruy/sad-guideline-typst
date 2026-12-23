#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering the foreign port of loading on an Import SAD]], [Declarant enters `CNSHA` (Shanghai) or `SGSIN` (Singapore) in #strong[Place of Loading/Discharge Code] on an `IM 4` import declaration instead of the Cambodian port of discharge (`KHKOS`).], [On import declarations (`IM`), Box 27 records the #strong[Place of Discharge] in Cambodia (e.g., `KHKOS`, `KHPNH`, `KHBAV`). Always verify the "Port of Discharge" or "Place of Delivery" field on the Bill of Lading.],
    [#strong[\2. Entering the 2-letter country code `KH` instead of the 5-character UN/LOCODE]], [Declarant types `KH` or `KOS` instead of the full 5-character UN/LOCODE `KHKOS`, triggering a reference table lookup error.], [Always enter the complete 5-character UN/LOCODE (`KHKOS`, `KHPNH`, `KHBAV`, `KHPOP`) from the ASYCUDA World location table (`F9`).],
    [#strong[\3. Mode of transport mismatch between Box 25 and Box 27]], [Declarant declares Sea Transport (`1`) in Box 25 (`mode-of-transport-at-border`) while selecting a landlocked border checkpoint (`KHBAV` Bavet) in Box 27.], [Ensure the location selected in #strong[Place of Loading/Discharge Code] supports the active border transport mode declared in Box 25.],
    [#strong[\4. Confusing Box 27 (Place of Loading/Discharge) with Box 30 (Location of Goods)]], [Declarant enters a private warehouse shed code or terminal gate code in Box 27 instead of the standard UN/LOCODE.], [Use Box 27 for the #strong[UN/LOCODE] of the port/border place (`KHKOS`, `KHPNH`), and use Box 30 (#strong[30 - Location of Goods]) for the specific customs warehouse/shed/terminal code where the cargo is stored awaiting examination.],
  )]
  , kind: table
  )

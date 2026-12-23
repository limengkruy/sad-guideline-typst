Box `23 - Customs Exchange Rate` displays a numeric multiplier rather than an alphanumeric code. However, #strong[Official Customs Exchange Rate] is directly indexed by the ISO 4217 currency code selected in `Box 22 - Currency and Total Invoice Amount` against the official GDCE exchange rate table:

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Invoice Currency Code (`Box 22`)], [Currency Name], [Illustrative #strong[Official Customs Exchange Rate] (`Box 23`) Behavior],),
    table.hline(),
    [`USD`], [United States Dollar], [Populates the official GDCE `KHR` per `1 USD` rate active on registration date (e.g., `4100` or `4065`).],
    [`EUR`], [Euro], [Populates the official GDCE `KHR` per `1 EUR` rate active on registration date (e.g., `4420`).],
    [`CNY`], [Chinese Yuan Renminbi], [Populates the official GDCE `KHR` per `1 CNY` rate active on registration date (e.g., `565`).],
    [`THB`], [Thai Baht], [Populates the official GDCE `KHR` per `1 THB` rate active on registration date (e.g., `118.5`).],
    [`KHR`], [Cambodian Riel], [Fixed at `1` (no currency conversion required).],
  )]
  , kind: table
  )

#emph[Note: All exchange rate figures above are illustrative. ASYCUDA World always applies the official GDCE exchange rate bulletin in force on the actual registration date.]

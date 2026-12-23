=== 1. Terms of Payment Codes (`term-of-payment-code`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Terms of Payment Code], [Payment Terms Description], [Operational Explanation],),
    table.hline(),
    [`1`], [`Letter of Credit (L/C)`], [Documentary Letter of Credit issued by a commercial bank guaranteeing payment upon presentation of compliant shipping documents.],
    [`2`], [`Telegraphic Transfer (T/T)`], [International wire transfer / SWIFT remittance (advance T/T, split T/T, or open account T/T after shipment).],
    [`3`], [`Cash`], [Direct cash settlement or cash-against-delivery where permitted by regulations.],
    [`4`], [`Documentary Collection (D/P, D/A)`], [Documents against Payment (`D/P`) or Documents against Acceptance (`D/A`) handled through collecting banks.],
    [`5`], [`Bank Guarantee / Standby L/C`], [Commercial settlement backed by a Standby Letter of Credit (`SBLC`) or Bank Letter of Guarantee (`L/G`).],
    [`9`], [`Other / No Financial Settlement`], [Other authorized settlement methods or non-commercial shipments without foreign exchange remittance.],
  )]
  , kind: table
  )

#divider()

=== 2. Illustrative Commercial Bank Codes (`bank-code`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Bank Code], [Bank Name], [Typical Branch Code (`bank-branch-code`)],),
    table.hline(),
    [`ABA`], [`Advanced Bank of Asia Ltd (ABA Bank)`], [`001` (Head Office --- Phnom Penh)],
    [`ACLB`], [`ACLEDA Bank Plc.`], [`001` (Headquarters --- Phnom Penh)],
    [`CANB`], [`Canadia Bank Plc.`], [`001` (Main Branch --- Phnom Penh)],
    [`FTB`], [`Foreign Trade Bank of Cambodia (FTB)`], [`001` (Head Office --- Phnom Penh)],
    [`JTRB`], [`J Trust Royal Bank Plc.`], [`001` (Main Branch --- Phnom Penh)],
    [`MAYB`], [`Maybank (Cambodia) Plc.`], [`001` (Phnom Penh Tower Branch)],
    [`VATT`], [`Vattanac Bank`], [`001` (Head Office --- Vattanac Capital)],
  )]
  , kind: table
  )

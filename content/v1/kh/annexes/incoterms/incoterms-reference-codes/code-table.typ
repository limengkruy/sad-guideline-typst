#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Code], [Term],),
    table.hline(),
    [CFR], [Cost and Freight],
    [CIF], [Cost, Insurance and Freight],
    [CIP], [Carriage and Insurance Paid To],
    [CNF], [Cost and Freight],
    [CPT], [Carriage Paid To],
    [DAF], [Delivered at Frontier],
    [DAP], [Delivered at Place],
    [DAT], [Delivered at Terminal],
    [DDP], [Delivered Duty Paid],
    [DDU], [Delivered Duty Unpaid],
    [DEQ], [Delivered Ex Quay (duty paid)],
    [DES], [Delivered Ex Ship],
    [EXW], [Ex Works],
    [FAS], [Free Alongside Ship],
    [FCA], [Free Carrier],
    [FOB], [Free On Board],
  )]
  , kind: table
  )

#figure(
  align(center)[#table(
    columns: 9,
    align: (auto,auto,auto,auto,auto,auto,auto,auto,auto,),
    table.header([Incoterms], [Seller], [First Carrier], [Alongside Ship], [On Board], [Arrival], [Alongside Ship (Dest.)], [Destination Place], [Buyer Warehouse],),
    table.hline(),
    [EXW - Ex Works], [Seller], [Buyer], [Buyer], [Buyer], [Buyer], [Buyer], [Buyer], [Buyer],
    [FCA - Free Carrier], [Seller], [Seller], [Buyer], [Buyer], [Buyer], [Buyer], [Buyer], [Buyer],
    [FAS - Free Alongside Ship], [Seller], [Seller], [Seller], [Buyer], [Buyer], [Buyer], [Buyer], [Buyer],
    [FOB - Free On Board], [Seller], [Seller], [Seller], [Seller], [Buyer], [Buyer], [Buyer], [Buyer],
    [CFR - Cost and Freight], [Seller], [Seller], [Seller], [Seller], [Seller], [Buyer], [Buyer], [Buyer],
    [CIF - Cost, Insurance and Freight], [Seller], [Seller], [Seller], [Seller], [Seller], [Buyer], [Buyer], [Buyer],
    [CPT - Carriage Paid To], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Buyer],
    [CIP - Carriage and Insurance Paid To], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Buyer],
    [DAT - Delivered at Terminal], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Buyer],
    [DAP - Delivered at Place], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Buyer],
    [DDP - Delivered Duty Paid], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller], [Seller],
  )]
  , kind: table
  )

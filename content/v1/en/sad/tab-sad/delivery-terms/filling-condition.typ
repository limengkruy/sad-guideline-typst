#strong[20 - Delivery Terms (Incoterms)] is mandatory for all commercial import and export declarations involving a commercial invoice or valuation assessment.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field (Localized Title)], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Incoterms Code (Sub-box 1)]], [Mandatory (M) / Conditional (C)], [Dropdown selection], [Required for all commercial import (`IM`) and export (`EX`) declarations. Identifies the 3-letter ICC Incoterms delivery condition (e.g., `CIF`, `FOB`, `CFR`, `EXW`, `FCA`, `CIP`, `DAP`, `DPU`, `DDP`).],
    [#strong[Named Place of Delivery (Sub-box 2)]], [Mandatory (M) / Conditional (C)], [Manual entry], [Required whenever #strong[Incoterms Code (Sub-box 1)] is populated; specifies the agreed named port, airport, border checkpoint, or city of delivery (e.g., `Sihanoukville`, `Phnom Penh`, `Shenzhen`).],
    [#strong[Situation Code (Sub-box 3)]], [Conditional (C)], [Dropdown selection], [Applicable when #strong[Incoterms Code (Sub-box 1)] and #strong[Named Place of Delivery (Sub-box 2)] are entered; indicates whether the named place of delivery is located inside Cambodia (`1`) or outside Cambodia (`2`).],
  )]
  , kind: table
  )

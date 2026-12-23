The completion behavior of #strong[Total Value Adjustments (KHR)] in Box `12 - Value Details` is governed by the declaration regime and the cost components entered in the #strong[Valuation Note] tab.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Total Value Adjustments (KHR)]], [Conditional (C)], [Calculated / Read-only], [Automatically calculated by ASYCUDA World in `KHR` whenever freight, insurance, other dutiable additions, or allowable deductions are entered in the #strong[Valuation Note] tab (primarily on `IM` import declarations). Remains `0` or blank when no valuation adjustments apply (for example, on `CIF` imports with no extra additions/deductions, outright `EX` exports where no valuation note adjustments are entered, or `IM 8` transit declarations).],
  )]
  , kind: table
  )

Because #strong[Total Value Adjustments (KHR)] is a system-calculated, read-only summary field on the main SAD form, declarants cannot edit it directly in Box `12 - Value Details`. Whenever the declared delivery terms in `20 - Delivery Terms (Incoterms)` require freight or insurance additions (such as `EXW`, `FCA`, `FOB`, or `CFR`), or when other dutiable additions or deductions apply under Prakas No. 387 MEF.CD, the declarant must complete the relevant cost fields in the #strong[Valuation Note] tab so that ASYCUDA World populates #strong[Total Value Adjustments (KHR)] automatically.

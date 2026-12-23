This reference section lists the standard codes and mathematical formulas used in the #strong[SAD - Valuation Note - General Segment] in ASYCUDAWorld.

#divider()

== 1. Calculation Working Mode Codes
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Working Mode Code], [Mode Description], [Apportionment Behavior in ASYCUDAWorld],),
    table.hline(),
    [`0`], [#strong[No Header Apportionment / Item-by-Item Entry]], [Header-level freight, insurance, other costs, and deductions on the General Segment are not prorated automatically. Use when the invoice is already `CIF` with zero adjustments, or when valuation adjustments are entered manually on each individual #strong[Valuation Note - Item Segment].],
    [`1`], [#strong[Automatic Apportionment by Invoice Value]], [Consignment-wide #strong[External Freight], #strong[Internal Freight], #strong[Insurance], #strong[Other Costs], and #strong[Deductions] entered on the General Segment are automatically prorated across all declaration items in proportion to each item's invoice value in KHR.],
    [`2`], [#strong[Automatic Apportionment by Gross Mass / Hybrid Mode]], [Consignment-wide freight and weight-dependent costs entered on the General Segment are prorated across all declaration items in proportion to each item's gross mass (`Box 35` / #strong[Total Consignment Gross Mass (kg)]), while value-based insurance/additions are prorated by value.],
  )]
  , kind: table
  )

#divider()

== 2. Incoterms® 2020 Reference Table and Valuation Impact
#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([Incoterms Code], [Full Name], [Freight Adjustment Required?], [Insurance Adjustment Required?], [Other Costs / Deductions Typical Treatment],),
    table.hline(),
    [`EXW`], [Ex Works], [#strong[Yes] (Add External Freight)], [#strong[Yes] (Add Insurance)], [#strong[Add] origin factory loading, inland haulage to export port, and export clearance fees in #strong[Other Costs / Additions (Foreign Currency)].],
    [`FCA`], [Free Carrier], [#strong[Yes] (Add External Freight)], [#strong[Yes] (Add Insurance)], [Add any unbilled origin port/terminal loading fees if incurred separately by buyer.],
    [`FAS`], [Free Alongside Ship], [#strong[Yes] (Add External Freight)], [#strong[Yes] (Add Insurance)], [Add origin vessel loading (`THC`) if billed separately to buyer.],
    [`FOB`], [Free On Board], [#strong[Yes] (Add External Freight)], [#strong[Yes] (Add Insurance)], [Standard baseline for sea/inland waterway shipments; add ocean freight and marine insurance to reach `CIF`.],
    [`CFR`], [Cost and Freight], [#strong[No] (Included in Invoice)], [#strong[Yes] (Add Insurance)], [Add marine cargo insurance premium only (plus any Article 8 additions).],
    [`CPT`], [Carriage Paid To], [#strong[No] (Included in Invoice)], [#strong[Yes] (Add Insurance)], [Add cargo insurance premium only (plus any Article 8 additions).],
    [`CIF`], [Cost, Insurance and Freight], [#strong[No] (Included in Invoice)], [#strong[No] (Included in Invoice)], [Invoice already reflects `CIF`. Enter #strong[Other Costs / Additions] only if royalties, assists, or unbilled surcharges exist.],
    [`CIP`], [Carriage and Insurance Paid To], [#strong[No] (Included in Invoice)], [#strong[No] (Included in Invoice)], [Invoice already reflects `CIP`. Enter adjustments only for unbilled Article 8 additions or post-entry inland transport deductions.],
    [`DAP`], [Delivered at Place], [#strong[No] (Included in Invoice)], [#strong[No] (Included in Invoice)], [If the named place is inland inside Cambodia (e.g., `PHNOM PENH`) and post-border domestic transport is separately itemized on the invoice, deduct post-border transport via #strong[Deductions Amount (Foreign Currency)].],
    [`DPU`], [Delivered at Place Unloaded], [#strong[No] (Included in Invoice)], [#strong[No] (Included in Invoice)], [Deduct separately itemized post-importation inland transport and destination unloading inside Cambodia if substantiated.],
    [`DDP`], [Delivered Duty Paid], [#strong[No] (Included in Invoice)], [#strong[No] (Included in Invoice)], [Deduct separately itemized Cambodian import duties/taxes and post-border domestic transport via #strong[Deductions Amount (Foreign Currency)].],
  )]
  , kind: table
  )

#divider()

== 3. Common ISO 4217 Currency Codes Used on the Valuation Note
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Currency Code], [Currency Name], [Typical Usage on the Valuation Note],),
    table.hline(),
    [`USD`], [United States Dollar], [Primary currency for commercial invoices, international ocean/air freight (`B/L`, `AWB`), and marine insurance policies.],
    [`KHR`], [Khmer Riel], [National monetary unit of the Kingdom of Cambodia; all customs values and tax bases are converted into `KHR`.],
    [`CNY`], [Chinese Yuan Renminbi], [Common invoice and cross-border freight currency for imports from China.],
    [`EUR`], [Euro], [Common invoice and freight currency for imports from the European Union.],
    [`THB`], [Thai Baht], [Common invoice and cross-border land transport currency for imports from Thailand.],
    [`VND`], [Vietnamese Dong], [Cross-border trade currency for imports from Vietnam.],
    [`JPY`], [Japanese Yen], [Common invoice currency for machinery, vehicles, and electronics imported from Japan.],
    [`SGD`], [Singapore Dollar], [Regional shipping line surcharge and feeder freight currency.],
  )]
  , kind: table
  )

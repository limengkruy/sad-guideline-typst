#block[
#block[
Important

]
#strong[CIF Valuation Baseline in Cambodia:] Under Article 21 of the Law on Customs (2007) and Prakas No. 387 MEF on Customs Valuation, import duties and taxes in the Kingdom of Cambodia are assessed on the #strong[CIF (Cost, Insurance, and Freight)] value at the first point of entry into the Cambodian customs territory. All foreign currency amounts on the Valuation Note are converted into #strong[Khmer Riel (KHR)] using the official customs exchange rate in force on the date of registration of the SAD.

]

#divider()

== Key Operational Guidelines
+ #strong[Multi-Currency Support Across Cost Elements:]
  ASYCUDAWorld allows each cost row on the #strong[SAD - Valuation Note - General Segment] (#strong[Total Invoice Amount (Foreign Currency)], #strong[External Freight Amount (Foreign Currency)], #strong[Internal Freight Amount (Foreign Currency)], #strong[Insurance Premium Amount (Foreign Currency)], #strong[Other Costs / Additions (Foreign Currency)], and #strong[Deductions Amount (Foreign Currency)]) to be declared in its own original billing currency. Always enter the exact currency code from the supporting invoice or transport document rather than manually converting currencies outside the system.

+ #strong[Rounding Remainder Allocation:]
  When #strong[Calculation Working Mode] `1` or `2` prorates header-level KHR costs across multiple items, ASYCUDAWorld rounds each item's apportioned KHR amount to the nearest whole Riel (`KHR`) and automatically assigns any 1--2 KHR rounding difference to the final item so that the sum of item-level CIF values matches #strong[Total CIF Customs Value in KHR] exactly.

+ #strong[Uninsured Shipments (Presumptive Insurance):]
  When goods are imported under `EXW`, `FCA`, `FAS`, `FOB`, `CFR`, or `CPT` without a commercial marine or cargo insurance policy, customs declarants must still declare the statutory insurance rate prescribed by GDCE valuation instructions in #strong[Insurance Premium Amount (Foreign Currency)] so that the final customs value reflects a complete `CIF` basis.

+ #strong[Supporting Documents Required for Audit:]
  Every non-zero entry in #strong[External Freight Amount (Foreign Currency)], #strong[Insurance Premium Amount (Foreign Currency)], #strong[Other Costs / Additions (Foreign Currency)], or #strong[Deductions Amount (Foreign Currency)] must be substantiated by documentary evidence uploaded or referenced in the #strong[Attached Documents (`Box 44` / Information Page)] tab (e.g., Freight Invoice, Bill of Lading showing freight charges, Insurance Certificate, Royalty Agreement, or Detailed Invoice Breakdown).

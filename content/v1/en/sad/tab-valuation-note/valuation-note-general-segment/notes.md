> [!IMPORTANT]
> **CIF Valuation Baseline in Cambodia:** Under Article 21 of the Law on Customs (2007) and Prakas No. 387 MEF on Customs Valuation, import duties and taxes in the Kingdom of Cambodia are assessed on the **CIF (Cost, Insurance, and Freight)** value at the first point of entry into the Cambodian customs territory. All foreign currency amounts on the Valuation Note are converted into **Khmer Riel (KHR)** using the official customs exchange rate in force on the date of registration of the SAD.

---

## Key Operational Guidelines

1. **Multi-Currency Support Across Cost Elements:**
   ASYCUDAWorld allows each cost row on the **SAD - Valuation Note - General Segment** (**Total Invoice Amount (Foreign Currency)**, **External Freight Amount (Foreign Currency)**, **Internal Freight Amount (Foreign Currency)**, **Insurance Premium Amount (Foreign Currency)**, **Other Costs / Additions (Foreign Currency)**, and **Deductions Amount (Foreign Currency)**) to be declared in its own original billing currency. Always enter the exact currency code from the supporting invoice or transport document rather than manually converting currencies outside the system.

2. **Rounding Remainder Allocation:**
   When **Calculation Working Mode** `1` or `2` prorates header-level KHR costs across multiple items, ASYCUDAWorld rounds each item's apportioned KHR amount to the nearest whole Riel (`KHR`) and automatically assigns any 1–2 KHR rounding difference to the final item so that the sum of item-level CIF values matches **Total CIF Customs Value in KHR** exactly.

3. **Uninsured Shipments (Presumptive Insurance):**
   When goods are imported under `EXW`, `FCA`, `FAS`, `FOB`, `CFR`, or `CPT` without a commercial marine or cargo insurance policy, customs declarants must still declare the statutory insurance rate prescribed by GDCE valuation instructions in **Insurance Premium Amount (Foreign Currency)** so that the final customs value reflects a complete `CIF` basis.

4. **Supporting Documents Required for Audit:**
   Every non-zero entry in **External Freight Amount (Foreign Currency)**, **Insurance Premium Amount (Foreign Currency)**, **Other Costs / Additions (Foreign Currency)**, or **Deductions Amount (Foreign Currency)** must be substantiated by documentary evidence uploaded or referenced in the **Attached Documents (`Box 44` / Information Page)** tab (e.g., Freight Invoice, Bill of Lading showing freight charges, Insurance Certificate, Royalty Agreement, or Detailed Invoice Breakdown).

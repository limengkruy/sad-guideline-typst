This reference section lists the standard codes and mathematical formulas used in the **SAD - Valuation Note - General Segment** in ASYCUDAWorld.

---

## 1. Calculation Working Mode Codes

| Working Mode Code | Mode Description | Apportionment Behavior in ASYCUDAWorld |
| :--- | :--- | :--- |
| `0` | **No Header Apportionment / Item-by-Item Entry** | Header-level freight, insurance, other costs, and deductions on the General Segment are not prorated automatically. Use when the invoice is already `CIF` with zero adjustments, or when valuation adjustments are entered manually on each individual **Valuation Note - Item Segment**. |
| `1` | **Automatic Apportionment by Invoice Value** | Consignment-wide **External Freight**, **Internal Freight**, **Insurance**, **Other Costs**, and **Deductions** entered on the General Segment are automatically prorated across all declaration items in proportion to each item's invoice value in KHR. |
| `2` | **Automatic Apportionment by Gross Mass / Hybrid Mode** | Consignment-wide freight and weight-dependent costs entered on the General Segment are prorated across all declaration items in proportion to each item's gross mass (`Box 35` / **Total Consignment Gross Mass (kg)**), while value-based insurance/additions are prorated by value. |

---

## 2. Incoterms® 2020 Reference Table and Valuation Impact

| Incoterms Code | Full Name | Freight Adjustment Required? | Insurance Adjustment Required? | Other Costs / Deductions Typical Treatment |
| :--- | :--- | :--- | :--- | :--- |
| `EXW` | Ex Works | **Yes** (Add External Freight) | **Yes** (Add Insurance) | **Add** origin factory loading, inland haulage to export port, and export clearance fees in **Other Costs / Additions (Foreign Currency)**. |
| `FCA` | Free Carrier | **Yes** (Add External Freight) | **Yes** (Add Insurance) | Add any unbilled origin port/terminal loading fees if incurred separately by buyer. |
| `FAS` | Free Alongside Ship | **Yes** (Add External Freight) | **Yes** (Add Insurance) | Add origin vessel loading (`THC`) if billed separately to buyer. |
| `FOB` | Free On Board | **Yes** (Add External Freight) | **Yes** (Add Insurance) | Standard baseline for sea/inland waterway shipments; add ocean freight and marine insurance to reach `CIF`. |
| `CFR` | Cost and Freight | **No** (Included in Invoice) | **Yes** (Add Insurance) | Add marine cargo insurance premium only (plus any Article 8 additions). |
| `CPT` | Carriage Paid To | **No** (Included in Invoice) | **Yes** (Add Insurance) | Add cargo insurance premium only (plus any Article 8 additions). |
| `CIF` | Cost, Insurance and Freight | **No** (Included in Invoice) | **No** (Included in Invoice) | Invoice already reflects `CIF`. Enter **Other Costs / Additions** only if royalties, assists, or unbilled surcharges exist. |
| `CIP` | Carriage and Insurance Paid To | **No** (Included in Invoice) | **No** (Included in Invoice) | Invoice already reflects `CIP`. Enter adjustments only for unbilled Article 8 additions or post-entry inland transport deductions. |
| `DAP` | Delivered at Place | **No** (Included in Invoice) | **No** (Included in Invoice) | If the named place is inland inside Cambodia (e.g., `PHNOM PENH`) and post-border domestic transport is separately itemized on the invoice, deduct post-border transport via **Deductions Amount (Foreign Currency)**. |
| `DPU` | Delivered at Place Unloaded | **No** (Included in Invoice) | **No** (Included in Invoice) | Deduct separately itemized post-importation inland transport and destination unloading inside Cambodia if substantiated. |
| `DDP` | Delivered Duty Paid | **No** (Included in Invoice) | **No** (Included in Invoice) | Deduct separately itemized Cambodian import duties/taxes and post-border domestic transport via **Deductions Amount (Foreign Currency)**. |

---

## 3. Common ISO 4217 Currency Codes Used on the Valuation Note

| Currency Code | Currency Name | Typical Usage on the Valuation Note |
| :--- | :--- | :--- |
| `USD` | United States Dollar | Primary currency for commercial invoices, international ocean/air freight (`B/L`, `AWB`), and marine insurance policies. |
| `KHR` | Khmer Riel | National monetary unit of the Kingdom of Cambodia; all customs values and tax bases are converted into `KHR`. |
| `CNY` | Chinese Yuan Renminbi | Common invoice and cross-border freight currency for imports from China. |
| `EUR` | Euro | Common invoice and freight currency for imports from the European Union. |
| `THB` | Thai Baht | Common invoice and cross-border land transport currency for imports from Thailand. |
| `VND` | Vietnamese Dong | Cross-border trade currency for imports from Vietnam. |
| `JPY` | Japanese Yen | Common invoice currency for machinery, vehicles, and electronics imported from Japan. |
| `SGD` | Singapore Dollar | Regional shipping line surcharge and feeder freight currency. |

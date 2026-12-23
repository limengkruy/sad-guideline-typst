ASYCUDAWorld enforces strict mathematical and procedural cross-checks between the **SAD - Valuation Note - General Segment**, the main SAD Header (**Boxes 20, 22, 23**), the Item Segments (**Boxes 35, 42, 46**), and the **Valuation Note - Item Segment**.

---

## 1. Synchronization with SAD Header Boxes (Boxes 20, 22, and 23)

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **VNG-01** | **Total Invoice Amount (Foreign Currency)**, **Invoice Currency Code** ↔ **Box 22** | The invoice currency code and total invoice amount in foreign currency on the Valuation Note General Segment must be identical to the currency code and total amount declared in **Box 22** of the SAD header. |
| **VNG-02** | **Invoice Exchange Rate** ↔ **Box 23** | The **Invoice Exchange Rate** on the Valuation Note General Segment must match the official exchange rate populated in **Box 23** for the registration date. |
| **VNG-03** | **Incoterms Code**, **Named Place of Delivery** ↔ **Box 20** | The **Incoterms Code** and **Named Place of Delivery** on the Valuation Note General Segment are directly synchronized with **Box 20** (Delivery Terms) on the SAD header. |

---

## 2. Incoterms® Cost-Element Consistency Rules

| Rule ID | Incoterms Code (Box 20) | Required Valuation Note Adjustments |
| :--- | :--- | :--- |
| **VNG-04** | `EXW` (Ex Works) | Both **External Freight Amount (Foreign Currency)** and **Insurance Premium Amount (Foreign Currency)** must be declared (`> 0.00`), and origin inland pick-up / export loading charges must be declared in **Other Costs / Additions (Foreign Currency)** (unless entered at the item level under Working Mode `0`). |
| **VNG-05** | `FOB`, `FCA`, `FAS` | Both **External Freight Amount (Foreign Currency)** and **Insurance Premium Amount (Foreign Currency)** must be declared (`> 0.00`) on the General Segment (or item level) to bring the value up to `CIF` at the Cambodian frontier/port. |
| **VNG-06** | `CFR`, `CPT` | International freight is already included in the invoice price, so **External Freight Amount (Foreign Currency)** should be `0.00` (unless separate unbilled freight surcharges exist), while **Insurance Premium Amount (Foreign Currency)** must be declared (`> 0.00`). |
| **VNG-07** | `CIF`, `CIP` | Both international freight and cargo insurance are already included in the invoice price. **External Freight Amount (Foreign Currency)** and **Insurance Premium Amount (Foreign Currency)** must be `0.00` unless supplementary unbilled charges apply. |
| **VNG-08** | `DAP`, `DPU`, `DDP` | Freight and insurance up to the named place are included in the invoice price. If the invoice includes post-importation inland transport inside Cambodia or Cambodian import duties/taxes that are separately itemized on the commercial invoice, those post-importation elements may be entered in **Deductions Amount (Foreign Currency)** subject to customs verification. |

---

## 3. Header-to-Item Aggregation & Apportionment Rules

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **VNG-09** | **Total Invoice Amount (Foreign Currency)** ↔ **Box 42** / **Item Invoice Price (Foreign Currency)** | The **Total Invoice Amount (Foreign Currency)** on the General Segment must equal the exact sum of **Box 42** (`Item Price`) across all items in the declaration: $$\text{Total Invoice Amount} = \sum_{i=1}^{n} \text{Item Invoice Price}_i$$ |
| **VNG-10** | **Total Consignment Gross Mass (kg)** ↔ **Box 35** | The **Total Consignment Gross Mass (kg)** on the General Segment must equal the exact sum of **Box 35** (`Gross Mass`) across all items in the declaration: $$\text{Total Gross Mass} = \sum_{i=1}^{n} \text{Item Gross Mass}_i$$ |
| **VNG-11** | **Total Added Costs in KHR** ↔ Cost Adjustment Rows | On the General Segment, **Total Added Costs in KHR** must equal the net sum of the individual adjustment rows in KHR: $$\text{Total Added Costs in KHR} = \text{External Freight}_{\text{KHR}} + \text{Internal Freight}_{\text{KHR}} + \text{Insurance}_{\text{KHR}} + \text{Other Costs}_{\text{KHR}} - \text{Deductions}_{\text{KHR}}$$ |
| **VNG-12** | **Total CIF Customs Value in KHR** ↔ **Valuation Note - Item Segment** / **Box 46** | The **Total CIF Customs Value in KHR** on the General Segment must equal: $$\text{Total Invoice Amount in KHR} + \text{Total Added Costs in KHR}$$ and must also equal the sum of **Item CIF Customs Value in KHR** across all items (with any single-Riel rounding remainder absorbed on the final item). |
| **VNG-13** | **Calculation Working Mode** ↔ Item Apportionment | When **Calculation Working Mode** is `1` (apportionment by value), each item $i$ receives a share of header-level freight, insurance, other costs, and deductions proportional to $\frac{\text{Item Invoice Amount in KHR}_i}{\text{Total Invoice Amount in KHR}}$. When set to `2` (apportionment by weight/hybrid), weight-based freight components are apportioned proportional to $\frac{\text{Item Gross Mass}_i}{\text{Total Consignment Gross Mass (kg)}}$. |

This guide explains how to complete each field of the **SAD - Valuation Note - General Segment** in ASYCUDAWorld and details the data types, formatting rules, and mathematical validations enforced by the system.

---

## Step-by-Step Filling Method

### Calculation Working Mode
1. Select the calculation mode code (`0`, `1`, or `2`) from the lookup list in the top-left corner of the Valuation Note General Segment:
   - Enter `1` (or `2` depending on office configuration for value/weight proration) when entering lump-sum freight, insurance, other costs, or deductions on the General Segment so ASYCUDAWorld automatically distributes them across all declaration items.
   - Enter `0` when no header-level apportionment is required (for example, pure `CIF` invoices with no adjustments, or declarations where costs are entered manually on each item's Valuation Note).

### Total Invoice Amount (Foreign Currency), Invoice Currency Code, Invoice Exchange Rate, and Total Invoice Amount in KHR
1. These four fields synchronize automatically from **Box 22** (Currency and Total Amount Invoiced) and **Box 23** (Exchange Rate) on the main SAD header.
2. Verify that `Total Invoice Amount in KHR` equals:
   $$\text{Total Invoice Amount in KHR} = \text{round}\left(\text{Total Invoice Amount (Foreign Currency)} \times \text{Invoice Exchange Rate}\right)$$

### External Freight Amount (Foreign Currency), External Freight Currency Code, External Freight Exchange Rate, and External Freight Amount in KHR
1. Under `EXW`, `FCA`, `FAS`, or `FOB` delivery terms, enter the total international freight charge shown on the Bill of Lading, Air Waybill, or freight invoice in **External Freight Amount (Foreign Currency)**.
2. Enter the 3-letter ISO 4217 currency code (e.g., `USD`) in **External Freight Currency Code**.
3. ASYCUDAWorld automatically retrieves the official GDCE exchange rate into **External Freight Exchange Rate** and calculates **External Freight Amount in KHR**.

### Internal Freight Amount (Foreign Currency), Internal Freight Currency Code, Internal Freight Exchange Rate, and Internal Freight Amount in KHR
1. Leave blank (`0.00`) for standard imports where all external transport up to the Cambodian border or port is already captured in External Freight or the CIF invoice.
2. If separate dutiable inland transport charges apply, enter the amount in **Internal Freight Amount (Foreign Currency)** and select the 3-letter currency code in **Internal Freight Currency Code**; the system populates the exchange rate and KHR amount automatically.

### Insurance Premium Amount (Foreign Currency), Insurance Currency Code, Insurance Exchange Rate, and Insurance Amount in KHR
1. Under `EXW`, `FCA`, `FAS`, `FOB`, `CFR`, or `CPT` terms, enter the cargo insurance premium from the insurance policy/certificate in **Insurance Premium Amount (Foreign Currency)**.
2. Enter the 3-letter currency code (e.g., `USD`) in **Insurance Currency Code**.
3. ASYCUDAWorld populates **Insurance Exchange Rate** and computes **Insurance Amount in KHR**.

### Other Costs / Additions (Foreign Currency), Other Costs Currency Code, Other Costs Exchange Rate, and Other Costs in KHR
1. If dutiable additions (such as `EXW` pick-up/loading fees, packing, commissions, royalties, or assists) apply to the consignment, enter the aggregate foreign currency value in **Other Costs / Additions (Foreign Currency)** and its 3-letter currency code in **Other Costs Currency Code**.
2. The system populates **Other Costs Exchange Rate** and calculates **Other Costs in KHR**.

### Deductions Amount (Foreign Currency), Deductions Currency Code, Deductions Exchange Rate, and Deductions Amount in KHR
1. If permissible deductions apply (such as documented post-importation inland delivery inside Cambodia included in a `DAP`/`DDP` invoice), enter the deductible amount in **Deductions Amount (Foreign Currency)** and its 3-letter currency code in **Deductions Currency Code**.
2. The system populates **Deductions Exchange Rate** and calculates **Deductions Amount in KHR**.

### Total Consignment Gross Mass (kg), Incoterms Code, Named Place of Delivery, Total Added Costs in KHR, and Total CIF Customs Value in KHR
1. Verify that **Total Consignment Gross Mass (kg)** matches the total gross weight of the shipment (sum of Box 35 across all items).
2. Confirm that **Incoterms Code** and **Named Place of Delivery** match Box 20.
3. Review **Total Added Costs in KHR** and **Total CIF Customs Value in KHR** before validating the declaration.

---

## Field-Level Data Validation Table

| Sub-Element | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Calculation Working Mode** | Text / Code | 1 character (`0`, `1`, `2`) | Must be a valid ASYCUDAWorld valuation working mode code. |
| **Total Invoice Amount (Foreign Currency)** | Number | Decimal `(15,2)` | Must be `> 0.00` and equal to Box 22 Total Invoice Amount. |
| **Invoice Currency Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Must be a valid ISO 4217 currency code active in the GDCE exchange rate table. |
| **Invoice Exchange Rate** | Number | Decimal `(12,4)` | Read-only system rate from the official GDCE weekly/daily rate table for the registration date. |
| **Total Invoice Amount in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `Total Invoice Amount (Foreign Currency) × Invoice Exchange Rate`. |
| **External Freight Amount (Foreign Currency)** | Number | Decimal `(15,2)` | Must be `>= 0.00`. If `> 0`, currency code is mandatory. |
| **External Freight Currency Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Valid ISO 4217 code; required when External Freight Amount `> 0`. |
| **External Freight Exchange Rate** | Number | Decimal `(12,4)` | System-populated from GDCE exchange rate table. |
| **External Freight Amount in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `External Freight Amount × External Freight Exchange Rate`. |
| **Internal Freight Amount (Foreign Currency)** | Number | Decimal `(15,2)` | Must be `>= 0.00`. If `> 0`, currency code is mandatory. |
| **Internal Freight Currency Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Valid ISO 4217 code; required when Internal Freight Amount `> 0`. |
| **Internal Freight Exchange Rate** | Number | Decimal `(12,4)` | System-populated from GDCE exchange rate table. |
| **Internal Freight Amount in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `Internal Freight Amount × Internal Freight Exchange Rate`. |
| **Insurance Premium Amount (Foreign Currency)** | Number | Decimal `(15,2)` | Must be `>= 0.00`. If `> 0`, currency code is mandatory. |
| **Insurance Currency Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Valid ISO 4217 code; required when Insurance Premium Amount `> 0`. |
| **Insurance Exchange Rate** | Number | Decimal `(12,4)` | System-populated from GDCE exchange rate table. |
| **Insurance Amount in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `Insurance Premium Amount × Insurance Exchange Rate`. |
| **Other Costs / Additions (Foreign Currency)** | Number | Decimal `(15,2)` | Must be `>= 0.00`. If `> 0`, currency code is mandatory. |
| **Other Costs Currency Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Valid ISO 4217 code; required when Other Costs Amount `> 0`. |
| **Other Costs Exchange Rate** | Number | Decimal `(12,4)` | System-populated from GDCE exchange rate table. |
| **Other Costs in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `Other Costs / Additions × Other Costs Exchange Rate`. |
| **Deductions Amount (Foreign Currency)** | Number | Decimal `(15,2)` | Must be `>= 0.00` and `< Total Invoice Amount`. If `> 0`, currency code is mandatory. |
| **Deductions Currency Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Valid ISO 4217 code; required when Deductions Amount `> 0`. |
| **Deductions Exchange Rate** | Number | Decimal `(12,4)` | System-populated from GDCE exchange rate table. |
| **Deductions Amount in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `Deductions Amount × Deductions Exchange Rate`. |
| **Total Consignment Gross Mass (kg)** | Number | Decimal `(15,3)` | Must be `> 0` and equal to the sum of Box 35 across all items. |
| **Incoterms Code** | Text | 3 uppercase letters (`[A-Z]{3}`) | Synchronized from Box 20; must be a valid ICC Incoterms® code. |
| **Named Place of Delivery** | Text | Up to 35 characters | Synchronized from Box 20. |
| **Total Added Costs in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated net sum of additions less deductions in KHR. |
| **Total CIF Customs Value in KHR** | Number | Integer / Decimal `(18,0)` | System-calculated: `Total Invoice Amount in KHR + Total Added Costs in KHR`. |

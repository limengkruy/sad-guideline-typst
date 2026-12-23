Completion of the **SAD - Valuation Note - General Segment** is governed by the declaration model (Box 1), the declared Incoterms® delivery terms (Box 20), and whether cost elements are declared at the consignment header level or item level.

---

## Summary Condition Matrix

| Sub-Element | Import (`IM 4`, `IM 5`, `IM 6`, `IM 7`) | Export (`EX 1`, `EX 2`, `EX 3`) | Transit (`TR 8`) |
| :--- | :--- | :--- | :--- |
| **Calculation Working Mode** | **Mandatory** (`0`, `1`, or `2`) | **Conditional / System Default** (`0`) | **Not Applicable** |
| **Total Invoice Amount (Foreign Currency)** | **Mandatory** (Synchronized from Box 22) | **Mandatory** (Synchronized from Box 22) | **Optional** |
| **Invoice Currency Code** | **Mandatory** (Synchronized from Box 22) | **Mandatory** (Synchronized from Box 22) | **Optional** |
| **Invoice Exchange Rate** | **Mandatory** (System-populated from Box 23) | **Mandatory** (System-populated from Box 23) | **Optional** |
| **Total Invoice Amount in KHR** | **System-Calculated** (Read-Only) | **System-Calculated** (Read-Only) | **System-Calculated** |
| **External Freight Amount / Currency / Rate / KHR** | **Conditional** - Mandatory when Incoterms do not include main carriage (`EXW`, `FCA`, `FAS`, `FOB`) and freight is apportioned from the header | **Not Required** (Exports valued on `FOB` basis) | **Not Applicable** |
| **Internal Freight Amount / Currency / Rate / KHR** | **Optional / Conditional** - Used only when dutiable inland haulage is separately invoiced | **Not Required** | **Not Applicable** |
| **Insurance Premium Amount / Currency / Rate / KHR** | **Conditional** - Mandatory when Incoterms do not include cargo insurance (`EXW`, `FCA`, `FAS`, `FOB`, `CFR`, `CPT`) and insurance is apportioned from the header | **Not Required** | **Not Applicable** |
| **Other Costs / Additions / Currency / Rate / KHR** | **Conditional** - Mandatory when Article 8 additions (`EXW` origin pick-up, packing, royalties, assists, commissions) apply at the header level | **Optional** | **Not Applicable** |
| **Deductions Amount / Currency / Rate / KHR** | **Conditional** - Used only when allowable post-importation costs or verified trade discounts are deducted from a `DAP`/`DDP`/`CIF` invoice | **Optional** | **Not Applicable** |
| **Total Consignment Gross Mass (kg)** | **System-Calculated** (Sum of Box 35 across all items) | **System-Calculated** (Sum of Box 35) | **System-Calculated** |
| **Incoterms Code & Named Place of Delivery** | **Mandatory** (Synchronized from Box 20) | **Mandatory** (Synchronized from Box 20) | **Optional** |
| **Total Added Costs in KHR** | **System-Calculated** (Read-Only) | **System-Calculated** (Read-Only) | **System-Calculated** |
| **Total CIF Customs Value in KHR** | **System-Calculated** (Read-Only) | **System-Calculated** (Read-Only) | **System-Calculated** |

---

## Detailed Condition Rules

### Calculation Working Mode
- **Mandatory on all multi-item and single-item import declarations.**
- Set to `1` or `2` when external freight, insurance, other costs, or deductions are entered once on the **General Segment** so ASYCUDAWorld automatically prorates those costs across all items.
- Set to `0` when all valuation adjustments are entered manually item-by-item on the **Valuation Note - Item Segment**, or when the commercial invoice is already on a full `CIF` basis with zero header-level additions or deductions.

### Total Invoice Amount (Foreign Currency), Invoice Currency Code, Invoice Exchange Rate, and Total Invoice Amount in KHR
- Automatically populated from **Box 22** (Currency and Total Amount Invoiced) and **Box 23** (Exchange Rate) on the main SAD page.
- Cannot be omitted on any commercial import or export declaration.

### External Freight Amount (Foreign Currency), External Freight Currency Code, External Freight Exchange Rate, and External Freight Amount in KHR
- **Mandatory** whenever the declared Incoterms code in Box 20 is `EXW`, `FCA`, `FAS`, or `FOB` (unless external freight is entered individually per item under Working Mode `0`).
- **Must be left blank (`0.00`)** when the declared Incoterms code is `CFR`, `CIF`, `CPT`, `CIP`, `DAP`, `DPU`, or `DDP` and the international freight is already included in the commercial invoice total, to avoid double-counting freight in the CIF customs value.

### Internal Freight Amount (Foreign Currency), Internal Freight Currency Code, Internal Freight Exchange Rate, and Internal Freight Amount in KHR
- **Conditional:** Completed only if there are separate dutiable inland transport charges prior to or up to the Cambodian frontier/port of entry that were not included in the external freight bill or commercial invoice.

### Insurance Premium Amount (Foreign Currency), Insurance Currency Code, Insurance Exchange Rate, and Insurance Amount in KHR
- **Mandatory** whenever the declared Incoterms code in Box 20 is `EXW`, `FCA`, `FAS`, `FOB`, `CFR`, or `CPT` (unless insurance is entered per item under Working Mode `0`).
- If the importer holds a marine/cargo insurance policy or certificate, the actual premium and currency are entered. If the shipment is uninsured or no insurance receipt is presented, the declarant must compute and enter the statutory presumptive insurance premium in accordance with GDCE valuation guidelines.
- **Must be left blank (`0.00`)** when the declared Incoterms code is `CIF` or `CIP` (or `DAP`/`DDP` with insurance included) and insurance is already embedded in the invoice price.

### Other Costs / Additions (Foreign Currency), Other Costs Currency Code, Other Costs Exchange Rate, and Other Costs in KHR
- **Conditional:** Mandatory whenever the buyer incurs dutiable additions under Prakas No. 387 MEF that are billed separately from the commercial invoice, such as:
  - Origin inland haulage, export clearance, and terminal handling charges (`THC`) under an `EXW` (Ex Works) contract;
  - Selling commissions, brokerage, or container/packing costs borne by the buyer;
  - Engineering, tooling, moulds, or materials ("assists") supplied by the buyer free of charge or at reduced cost;
  - Royalties and license fees paid as a condition of sale of the imported goods.

### Deductions Amount (Foreign Currency), Deductions Currency Code, Deductions Exchange Rate, and Deductions Amount in KHR
- **Conditional:** Completed only when the commercial invoice includes post-importation charges (such as domestic delivery inside Cambodia beyond the port/border of entry under `DAP` or `DDP` terms, or post-importation assembly/maintenance) or a separately itemized allowable trade discount that is documented on the invoice and approved by customs.

### Total Consignment Gross Mass (kg), Incoterms Code, Named Place of Delivery, Total Added Costs in KHR, and Total CIF Customs Value in KHR
- **System-Synchronized / Read-Only:** Populated automatically from Box 20, Box 35, and the Valuation Note calculation engine.

Uploading legible digital scans in the **SAD - Scanned Document** tab is **mandatory** for all commercial customs declarations lodged in ASYCUDAWorld so that customs officers can verify the declared data against the original commercial and regulatory documents.

---

## Summary Condition Matrix

| Sub-Element Group | Import (`IM 4`, `IM 5`, `IM 6`, `IM 7`) | Export (`EX 1`, `EX 2`, `EX 3`) | Transit (`TR 8`) |
| :--- | :--- | :--- | :--- |
| **Customs Office Code, Customs Office Name, Model of Declaration, General Regime** | **System-Populated** (From Box A & Box 1) | **System-Populated** (From Box A & Box 1) | **System-Populated** |
| **Registration Year, Registration Serial, Registration Number, Registration Date** | **System-Generated** (Upon Registration) | **System-Generated** (Upon Registration) | **System-Generated** |
| **Declarant Reference Year, Declarant Reference Number** | **System-Populated** (From Box 7) | **System-Populated** (From Box 7) | **System-Populated** |
| **Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, Assessment Date** | **System-Generated** (Upon Assessment) | **System-Generated** (Upon Assessment) | **System-Generated** |
| **Number of Items, Declarant Name, Declarant Code** | **System-Populated** (From Box 5 & Box 14) | **System-Populated** (From Box 5 & Box 14) | **System-Populated** |
| **Company Code (TIN)** | **System-Populated** (From Box 8 Importer TIN) | **System-Populated** (From Box 2 Exporter TIN) | **System-Populated** |
| **Scanned Electronic Files List** | **Mandatory** - Must contain legible scans of all documents registered on the Attached Document tab | **Mandatory** - Must contain legible scans of all export documents | **Mandatory** - Transit manifest, invoice, and packing list scans |

---

## Detailed Condition Rules

### 1. One-to-One Correspondence with the Attached Document Tab
- Every supporting document registered in the **SAD - Attached Document** tab (Commercial Invoice, Packing List, Bill of Lading / Air Waybill / Road Manifest, Freight/Insurance Invoice, Certificate of Origin, QIP Master List, or Ministry Import/Export Permit) must have a corresponding scanned file uploaded in **Scanned Electronic Files List** (unless the document is already transmitted as a native electronic dataset via the ASEAN Single Window `tab-asw-scanned-document` or Cambodia National Single Window `NSW`, where attaching the PDF copy is still recommended for rapid officer review).

### 2. Mandatory Scans for Yellow and Red Lane Documentary Verification
- When ASYCUDAWorld's selectivity engine assigns a declaration to the **Yellow Lane** (Documentary Check) or **Red Lane** (Documentary Check + Physical Inspection), the Customs Verification Officer opens the **Scanned Electronic Files List** immediately to audit:
  1. **Commercial Invoice (`001`)** - verifying buyer/seller identity, description of goods, quantities, unit prices, currency, and Incoterms;
  2. **Packing List (`002`)** - verifying package counts, net mass (`Box 38`), and gross mass (`Box 35`);
  3. **Transport Document (`705` / `740` / `730`)** - verifying consignee, port of loading, container numbers, gross weight, and freight charges;
  4. **Preferential Certificate of Origin (`861`–`870`)** - verifying overleaf notes, authorized signatures/seals, origin criteria, and third-party invoicing details;
  5. **Permits / Tax Exemption Letters (`851`–`857`)** - verifying validity dates, HS codes, and approved quantities.

### 3. Additional Supporting Scans for Valuation or Classification Queries
- If a Customs Valuation or Classification Officer issues an electronic query on the declaration, the declarant may be required to upload supplementary scanned evidence in **Scanned Electronic Files List** (such as bank telegraphic transfer `T/T` slips, sales contracts, product technical data sheets, catalog specifications, or royalty agreements).

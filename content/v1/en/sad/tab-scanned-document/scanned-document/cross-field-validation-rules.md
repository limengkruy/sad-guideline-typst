ASYCUDAWorld and Customs Verification Officers enforce strict cross-checks between the **SAD - Scanned Document** tab, the **SAD - Attached Document** tab, and the data declared across the SAD Header and Item Segments.

---

## 1. System Synchronization Rules

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **SCD-01** | **Customs Office Code**, **Model of Declaration**, **General Regime**, **Number of Items** ↔ **SAD Header (`Boxes A, 1, 5`)** | All declaration identification fields on the **SAD - Scanned Document** tab are read-only mirrors of the main SAD Header. |
| **SCD-02** | **Declarant Code**, **Declarant Name** ↔ **Box 14** | Synchronized automatically with **Box 14 (Declarant/Representative)**. |
| **SCD-03** | **Company Code (TIN)** ↔ **Box 8 / Box 2** | For import regimes (`IM`), **Company Code (TIN)** must match the Importer/Consignee TIN in **Box 8**. For export regimes (`EX`), it must match the Exporter/Consignor TIN in **Box 2**. |

---

## 2. Documentary Reconciliation Rules (`Scanned Document` ↔ `Attached Document` ↔ `SAD Boxes`)

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **SCD-04** | **Scanned Electronic Files List** ↔ **Attached Supporting Documents List (`tab-attached-document`)** | Every document registered in the **Attached Supporting Documents List** on the **Attached Document** tab must have a corresponding electronic file uploaded in **Scanned Electronic Files List** with matching document type code and reference number. |
| **SCD-05** | Uploaded **Commercial Invoice (`001`)** Scan ↔ **Boxes 2, 8, 20, 22, 42** | The scanned Commercial Invoice in **Scanned Electronic Files List** must visually substantiate the Exporter (`Box 2`), Importer (`Box 8`), Incoterms (`Box 20`), Currency & Total Invoice Amount (`Box 22`), and Item Prices (`Box 42`). |
| **SCD-06** | Uploaded **Packing List (`002`)** & **Transport Document (`705`/`740`/`730`)** Scans ↔ **Boxes 6, 18, 21, 31, 35, 38** | The scanned Packing List and Bill of Lading / Air Waybill must substantiate the Total Packages (`Box 6`), Vessel/Truck ID (`Box 18`/`21`), Container Numbers (`Box 31`), Gross Mass (`Box 35`), and Net Mass (`Box 38`). |
| **SCD-07** | Uploaded **Certificate of Origin (`861`–`870`)** Scan ↔ **Boxes 33, 34, 36** | When preferential duty is claimed in **Box 36**, the scanned Certificate of Origin in **Scanned Electronic Files List** must match the Country of Origin (`Box 34`), HS Code (`Box 33`), invoice number/date, and contain valid issuing authority signatures/seals (or match the electronic dataset in `tab-asw-scanned-document`). |

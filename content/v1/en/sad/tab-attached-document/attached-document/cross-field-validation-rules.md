ASYCUDAWorld performs automated cross-checks between the **SAD - Attached Document** tab, the SAD Item Segment (**Boxes 31, 33, 35, 36, 37, 38, 40, 41, 42, and 44**), the **Cambodia National Single Window (NSW)** license database, and the **Scanned Document** tab.

---

## 1. Synchronization with SAD Item Segment and Box 44

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **ATD-01** | **Associated Item Number** ↔ **Number of Items** (`Box 5` / `Box 32`) | **Associated Item Number** must be `0` (declaration-level) or an integer between `1` and **Number of Items**. Referencing an item number greater than **Number of Items** triggers an immediate validation error. |
| **ATD-02** | **Attached Supporting Documents List** ↔ **Box 44** | Every document registered with an **Associated Item Number** $\ge 1$ (and header-level documents linked to items) automatically populates the document summary codes and references in **Box 44** of the respective item. |
| **ATD-03** | **Attached Document Code** (Transport Document) ↔ **Box 25** & **Box 40** | The transport document registered (`705` Bill of Lading for sea mode `1`, `740` Air Waybill for air mode `4`, `730` Road Manifest/Waybill for road mode `3`) must match the mode of transport in **Box 25** and the cargo manifest / transport document reference in **Box 40**. |
| **ATD-04** | **Attached Document Code** (Certificate of Origin) ↔ **Box 34** & **Box 36** | If a preferential tariff code (`AFTA`, `ACFTA`, `AKFTA`, `AJCEP`, `AANZFTA`, `RCEP`, `CCFTA`, `CKFTA`) is declared in **Box 36**, the matching **Certificate of Origin (C/O)** document code must be present for that **Associated Item Number**, and its issuing country must match **Box 34 (Country of Origin)**. |
| **ATD-05** | **Attached Document Issue Date** ↔ **Registration Date** | The **Attached Document Issue Date** must be on or before the SAD **Registration Date** (`Attached Document Issue Date <= Registration Date`). |

---

## 2. License, Permit, and QIP Master List Write-Off Validation Rules

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **ATD-06** | **Attached Document Reference Number** ↔ **Importer TIN (`Box 8`)** | When an electronic import/export license, SPS permit, or QIP CDC Master List is referenced in **Attached Document Reference Number**, ASYCUDAWorld verifies that the permit is active, un-expired, and issued to the **Importer/Consignee TIN** declared in **Box 8** (or Exporter in **Box 2**). |
| **ATD-07** | **License / Permit Line Item Number** ↔ **Box 33 (Commodity Code)** | The HS/AHTN commodity code declared in **Box 33** for the **Associated Item Number** must match the approved HS code on the specified **License / Permit Line Item Number**. |
| **ATD-08** | **License Written-Off Value Amount** & **License Deduction Unit of Measurement** ↔ **Box 35 / Box 38 / Box 41 / Box 42** | The **License Written-Off Value Amount** and **License Deduction Unit of Measurement** must match the declared item quantity (`Box 38 Net Mass` for `KGM`, `Box 41 Supplementary Units` for `NMB`/`LTR`, or `Box 42 Item Price` for value-based permits) and must be $\le$ the remaining unutilized balance on the permit line item. |
| **ATD-09** | **Attached Supporting Documents List** ↔ **Scanned Document Tab** | Every document listed in **Attached Supporting Documents List** must have a corresponding legible PDF/image uploaded in the **Scanned Document** tab (or transmitted electronically via `NSW` / `ASW`). |

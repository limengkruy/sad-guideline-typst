## General Rule
The **SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)** section is **conditionally required** when:
1. The imported goods are subject to a **pre-arrival or clearance-stage CVDS Valuation Approval / Advance Ruling** issued by GDCE (e.g., motor vehicles, heavy machinery, brand-name electronics, or goods with an approved transaction value ruling).
2. The declaration is routed to the **Yellow or Red Lane** for **Customs Valuation Query / Price Verification** by the Customs Valuation Unit, requiring the declarant or customs officer to record the CVDS approval reference and attach supporting price evidence.
3. The importer is claiming an approved **Advance Ruling on Customs Valuation** or **Best Trader Incentive Group (BTIG)** valuation arrangement referenced in **SAD Box 44**.

For routine standard declarations where no separate CVDS ruling or valuation query applies, the header fields are auto-populated from the SAD and the CVDS ruling fields remain optional.

---

## Field-by-Field Filling Conditions

| Field Title (EN) | Condition | Operational Rule |
| :--- | :--- | :--- |
| **Customs Office Code** | **System Auto-Populated / Mandatory** | Auto-populated from **SAD Box A** (`Office of Lodgement`). |
| **Customs Office Name** | **System Auto-Populated** | Auto-populated from the GDCE customs office reference table. |
| **Declaration Model Code** | **System Auto-Populated / Mandatory** | Auto-populated from **SAD Box 1 (Sub-box 1)** (typically `IM`). |
| **CVDS Valuation Approval Ruling Number** | **Conditional (Mandatory when CVDS ruling applies)** | Required whenever an official CVDS valuation certificate, advance ruling on valuation, or valuation verification decision has been issued for the shipment. |
| **Valuation Ruling Approval Date** | **Conditional (Mandatory when Ruling Number is entered)** | Required (`DD/MM/YYYY`) whenever **CVDS Valuation Approval Ruling Number** is populated. |
| **Linked Customs Declaration Number** | **System Auto-Populated** | Populated automatically with the SAD `Registration Number` (`C-Number`) upon registration. |
| **Linked Declaration Registration Date** | **System Auto-Populated** | Populated automatically with the SAD `Registration Date` (`DD/MM/YYYY`) upon registration. |
| **Customs Clearance Office Code** | **Mandatory (when CVDS tab is used)** | Defaults to **SAD Box A** or **Box 29**; select the customs branch conducting actual cargo clearance. |
| **Customs Clearance Office Name** | **System Auto-Populated** | Auto-populated based on **Customs Clearance Office Code**. |
| **Importer Code (TIN)** | **System Auto-Populated / Mandatory** | Auto-populated from **SAD Box 8 (`Consignee / Importer TIN`)**. |
| **Importer Name** | **System Auto-Populated / Mandatory** | Auto-populated from **SAD Box 8**. |
| **Exporter Code (TIN)** | **Optional / Conditional** | Enter the foreign supplier/exporter code if registered in CVDS, or `N/A` / supplier ID for foreign entities (mandatory for domestic export valuation records). |
| **Exporter Name** | **System Auto-Populated / Mandatory** | Auto-populated from **SAD Box 2 (`Exporter / Consignor`)** or entered manually from the commercial invoice. |
| **CVDS Supporting Documents Grid** | **Conditional (Mandatory when CVDS ruling or valuation query applies)** | Must list at least 1 valuation supporting document (e.g., CVDS Approval Certificate, Sales Contract, Manufacturer Price List, or Telegraphic Transfer `T/T` slip) when a CVDS verification is performed. |

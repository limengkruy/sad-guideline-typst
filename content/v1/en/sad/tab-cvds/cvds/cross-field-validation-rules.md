ASYCUDA World performs cross-field and cross-tab validation between the **SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)** section, the **Main SAD Tab (`tab-sad`)**, the **Valuation Note Tab (`tab-valuation-note`)**, and the **Attached Documents Tab (`tab-attached-document`)**:

---

## 1. Cross-Tab Validation with Main SAD and Valuation Note

| Rule ID | Cross-Checked Fields | Validation Logic |
| :--- | :--- | :--- |
| **CVDS-CF-01** | **Importer Code (TIN)** & **Importer Name** vs. **SAD Box 8 (`Consignee`)** | The **Importer Code (TIN)** and **Importer Name** in the CVDS tab must match **SAD Box 8** AND must match the beneficiary TIN recorded on the **CVDS Valuation Approval Ruling Number**. A CVDS ruling issued to one importer cannot be used by a different importer TIN. |
| **CVDS-CF-02** | **Exporter Name** vs. **SAD Box 2 (`Exporter / Consignor`)** | The foreign supplier/exporter name in **Exporter Name** must correspond to the consignor declared in **SAD Box 2** and on the Commercial Invoice. |
| **CVDS-CF-03** | **CVDS Valuation Approval Ruling Number** vs. **SAD Box 44 (`Additional Information / Documents`)** & **Attached Documents Tab** | Whenever a **CVDS Valuation Approval Ruling Number** is declared in the CVDS tab, the corresponding ruling/approval reference should also be declared in the **Attached Documents Tab (`tab-attached-document`)** / **SAD Box 44**, and the declared **Item Price (Box 42)** and **Valuation Method (Box 43)** must conform to the approved CVDS valuation ruling. |
| **CVDS-CF-04** | **CVDS Supporting Documents Grid** vs. **SAD Box 43 (`Valuation Method`)** | - If **SAD Box 43** is `1` (WTO Method 1 - Transaction Value), the **CVDS Supporting Documents Grid** should contain commercial transaction evidence (Commercial Invoice, Sales Contract, Bank Remittance `T/T` or `L/C`, or Advance Valuation Ruling). <br>- If **SAD Box 43** is `2`, `3`, or `6` (following a CVDS valuation uplift/adjustment), the grid must reference the official **CVDS Valuation Decision / Benchmark Record** used to determine the customs value in **Box 45 (`Adjustment`)** or **Box 46 (`Statistical Value`)**. |
| **CVDS-CF-05** | **Customs Office Code** & **Linked Customs Declaration Number** vs. **SAD Box A** | **Customs Office Code**, **Linked Customs Declaration Number**, and **Linked Declaration Registration Date** must match the official registration details in **SAD Box A**. |

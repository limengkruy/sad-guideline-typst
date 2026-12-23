## Common Attached Document & Permit Codes in Box 44 (`Attached Document Code`)

The table below lists standard document type codes configured in **ASYCUDA World** and the **Cambodia National Single Window (CNSW)** for **Box 44** and the **Attached Document** tab:

| Document Code | Document Title / Category | Issuing Authority / Source | When Required in Box 44 |
| :--- | :--- | :--- | :--- |
| `001` / `380` | **Commercial Invoice** (`វិក្កយបត្រពាណិជ្ជកម្ម`) | Foreign Supplier / Exporter | **Mandatory** for all commercial import and export SADs. |
| `002` / `271` | **Packing List** (`បញ្ជីវេចខ្ចប់ទំនិញ`) | Foreign Supplier / Exporter | **Mandatory** for all containerized and packaged shipments. |
| `003` / `861` | **Certificate of Origin (C/O - Form D, Form E, Form RCEP, Form CCFTA, Form AK, etc.)** | Authorized Issuing Body in Exporting Country (via ASW/CNSW or Original Paper) | **Mandatory** whenever a preferential tariff rate is claimed in **Box 36** (or for export origin certification). |
| `705` / `740` | **Bill of Lading (B/L) / Air Waybill (AWB) / Road Consignment Note** | Carrier / Shipping Line / Airline | **Mandatory** for all cargo declarations (cross-referenced with **Box 40**). |
| `851` / `LPCO` | **Import / Export Permit or Sanitary & Phytosanitary (SPS) Certificate** | Line Ministries via CNSW (`MAFF`, `MoH`, `MoE`, `MISTI`, `MME`, `MOC`, `TRC`) | **Mandatory** for goods listed under **Sub-Decree No. 370 ANKr.BK** (Prohibited and Restricted Goods). |
| `911` / `QIP` | **CDC / GDCE Qualified Investment Project (QIP) Master List Approval** | Council for the Development of Cambodia (`CDC`) & `GDCE` via CNSW | **Mandatory** when claiming QIP duty/tax exemption (`030`/`032`) in **Box 37**. |
| `912` / `EXM` | **MEF / GDCE Duty and Tax Exemption Authorization Letter** | Ministry of Economy and Finance (`MEF`) / `GDCE` | **Mandatory** for diplomatic (`001`), grant-aid (`010`/`020`), or special statutory exemptions in **Box 37**. |

---

## Sub-Field Usage Summary for Quota Write-Off

| Box 44 Sub-Field | Role in CNSW / ASYCUDA World Quota Management |
| :--- | :--- |
| **`License / Permit Reference Number`** | Links the item line to the specific electronic permit or QIP Master List ID stored in the ASYCUDA World license server. |
| **`Deducted Value from License`** | Deducts the declared item value from the permit's remaining value ceiling. |
| **`Deducted Quantity from License`** | Deducts the declared item quantity (`KGM`, `U`, `LTR`, `MTK`) from the permit's remaining quantity ceiling. |

ASYCUDAWorld enforces strict workflow and cross-field controls between the **SAD - Selectivity Control** tab, the **Assessment Notice**, **Box D (Control by Office of Destination / Customs Release)**, and the supporting document tabs.

---

## 1. Workflow Gating & Assessment Synchronization Rules

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **SEL-01** | **Assigned Selectivity Lane Color** ↔ **Registration Number (`C`)** | Selectivity routing is triggered only after the SAD passes all header, item, valuation, tax, and attached-document validations and receives an official **Registration Number (`C`)** and **Registration Date**. |
| **SEL-02** | **Assigned Selectivity Lane Color** (`YELLOW` / `RED`) ↔ **Assessment Number (`A`)** | While **Assigned Selectivity Lane Color** remains `YELLOW` or `RED`, ASYCUDAWorld blocks final duty assessment (`Assessment Number` is not generated) and blocks issuance of a Cargo Release / Exit Note. |
| **SEL-03** | **Re-routing Justification** & **Selectivity Control Log & Findings Grid** ↔ Lane Transition (`YELLOW`/`RED` → `GREEN`) | An authorized Customs Officer cannot re-route a `YELLOW` or `RED` declaration to `GREEN` unless **Re-routing Justification** is populated and the inspection findings are recorded in **Selectivity Control Log & Findings Grid**. |
| **SEL-04** | Re-routing to `GREEN` ↔ **Tab Assessment Notice** | Immediately upon re-routing a declaration from `YELLOW` or `RED` to `GREEN`, ASYCUDAWorld generates the **Assessment Year**, **Assessment Serial (`A`)**, **Assessment Number**, and **Assessment Date**, and populates the **Assessment Notice** tab for payment. |

---

## 2. Risk Profile Triggers Across SAD Boxes

| Rule ID | Related SAD Boxes | Selectivity Routing Relationship |
| :--- | :--- | :--- |
| **SEL-05** | **Box 8 (Importer TIN)** ↔ **BTIG / AEO Status** | Importers holding active **Best Trader Incentive Group (BTIG)** or **Authorized Economic Operator (AEO)** status in the GDCE Risk Management database receive preferential **Green (`GREEN`)** or **Blue (`BLUE`)** lane routing unless a specific high-priority regulatory or random check rule applies. |
| **SEL-06** | **Box 33 (HS Code)**, **Box 36 (Preference)**, **Box 37 (CPC)** ↔ **Yellow / Red Lane** | Declarations claiming preferential tariff treatment (`Box 36`), QIP/special tax exemptions (`Box 37`), or declaring restricted/high-duty commodities (`Box 33`, such as vehicles in `tab-vehicles` or excisable goods) are cross-checked against targeted documentary (`YELLOW`) or physical (`RED`) risk rules. |
| **SEL-07** | **Containers Tab (`tab-containers`)** & **Box 31** ↔ **Red Lane NII / Seal Check** | For containerized shipments routed to `RED`, the examining officer verifies the physical container numbers and customs/carrier seals against the **Containers** tab and records the verification in **Selectivity Control Log & Findings Grid** and **Box D**. |

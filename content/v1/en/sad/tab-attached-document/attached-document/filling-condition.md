Completion of the **SAD - Attached Document** tab is **mandatory** for all commercial import, export, warehousing, and transit declarations in ASYCUDAWorld. ASYCUDAWorld dynamically generates required document rows in **Attached Supporting Documents List** based on the regime declared in **Box 1 / Box 37**, the mode of transport in **Box 25**, the HS/AHTN tariff code in **Box 33**, and the preference code in **Box 36**.

---

## Summary Condition Matrix

| Sub-Element Group | Declaration Header Documents (`Associated Item Number = 0`) | Item-Specific Regulatory / Origin Documents (`Associated Item Number >= 1`) | License / Quota Write-Off Permits (QIP / NSW e-Permits) |
| :--- | :--- | :--- | :--- |
| **Customs Office Code, Customs Office Name, Model of Declaration, General Regime** | **System-Populated** (From Box A & Box 1) | **System-Populated** (From Box A & Box 1) | **System-Populated** |
| **Registration Year, Registration Serial, Registration Number, Registration Date** | **System-Generated** (Upon Registration) | **System-Generated** (Upon Registration) | **System-Generated** |
| **Declarant Reference Year, Declarant Reference Number** | **System-Populated** (From Box 7) | **System-Populated** (From Box 7) | **System-Populated** |
| **Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, Assessment Date** | **System-Generated** (Upon Assessment) | **System-Generated** (Upon Assessment) | **System-Generated** |
| **Number of Items, Declarant Code, Declarant Name** | **System-Populated** (From Box 5 & Box 14) | **System-Populated** (From Box 5 & Box 14) | **System-Populated** |
| **Associated Item Number** | **Mandatory** (`0` for header-level documents) | **Mandatory** (`1..999` matching Box 32) | **Mandatory** (`1..999` matching Box 32) |
| **Attached Document Code & Attached Document Type Name** | **Mandatory** | **Mandatory** | **Mandatory** |
| **Attached Document Reference Number** | **Mandatory** | **Mandatory** | **Mandatory** (Must match active NSW / CDC license ID) |
| **Attached Document Issue Date** | **Mandatory** | **Mandatory** | **Mandatory** |
| **License / Permit Line Item Number & License Item Description** | **Not Applicable** (`0` / Blank) | **Not Applicable** unless quota-controlled | **Mandatory** |
| **License Written-Off Value Amount & License Deduction Unit of Measurement** | **Not Applicable** (`0` / Blank) | **Not Applicable** unless quota-controlled | **Mandatory** |
| **Attached Supporting Documents List** | **Mandatory** (At least core commercial & transport docs) | **Mandatory** (All tariff/regime-triggered docs) | **Mandatory** |

---

## Detailed Condition Rules

### 1. Core Mandatory Documents for All Commercial Declarations
Every commercial import (`IM 4`, `IM 5`, `IM 6`, `IM 7`) or export (`EX 1`, `EX 2`, `EX 3`) declaration must register at minimum:
- **Commercial Invoice** (e.g., code `001` / `380`);
- **Packing List** (e.g., code `002` / `271`);
- **Transport Document** matching the mode of transport in Box 25: Bill of Lading (`705`), Air Waybill (`740`), or Road Transport Manifest / Waybill (`730`).

### 2. Conditional Documents Triggered by Preferential Origin (Box 36)
- Whenever a preferential tariff code is claimed in **Box 36** (such as `AFTA` / ATIGA, `ACFTA`, `AKFTA`, `AJCEP`, `AANZFTA`, `RCEP`, `CCFTA`, or `CKFTA`), the corresponding **Certificate of Origin (C/O)** code (`Form D`, `Form E`, `Form AK`, `Form AJ`, `Form AANZ`, `Form RCEP`, `Form CCFTA`, etc.) is **mandatory** for that item (`Associated Item Number >= 1`), along with its exact reference number and issuance date.

### 3. Conditional Documents Triggered by Special Regimes & Reliefs (Box 37)
- When a special duty exemption or relief procedure is claimed in **Box 37**—such as a Qualified Investment Project (`QIP`) import under the Council for the Development of Cambodia (`CDC`), diplomatic relief, government-borne tax (`State Charge`), or Special Economic Zone (`SEZ`) admission—the corresponding **CDC Master List**, **Ministry of Economy and Finance (MEF) Authorization Letter**, or **Diplomatic Protocol Note** is **mandatory**.

### 4. Conditional Documents Triggered by Regulated HS Codes (Box 33 - Prohibited & Restricted Goods)
- When the 8-digit AHTN code in **Box 33** falls under the Sub-Decree on Prohibited and Restricted Goods (for example, pharmaceuticals, medical devices, agricultural chemicals, live animals/plants, food products, telecommunications equipment, petroleum, or industrial precursors), the relevant **Import/Export Permit or SPS Certificate** issued via the **Cambodia National Single Window (NSW)** by the competent ministry (`MoH`, `MAFF`, `MOC`, `MME`, `MPTC`, `MoE`) is **mandatory**, including the **License / Permit Line Item Number**, **License Written-Off Value Amount**, and **License Deduction Unit of Measurement**.

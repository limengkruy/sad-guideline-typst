The ASYCUDA World system enforces strict cross-field and cross-tab validation between the **SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)** section, the **Main SAD Tab (`tab-sad`)**, the **Assessment Notice Tab (`tab-assessment-notice`)**, and the **Electronic Cargo Manifest (`e-Manifest`)**:

---

## 1. Cross-Tab Validation with Main SAD Boxes

| Rule ID | Cross-Checked Fields | Validation Logic |
| :--- | :--- | :--- |
| **CNT-CF-01** | **Declared Containers Grid** vs. **SAD Box 19 (`Containerized Indicator`)** | - If **SAD Box 19 = `1`**, the **Declared Containers Grid** MUST contain at least 1 valid container entry. ASYCUDA World will block SAD registration if the grid is empty. <br>- If **SAD Box 19 = `0`**, the **Declared Containers Grid** must remain empty. |
| **CNT-CF-02** | **Number of Packages in Container** (Sum across Grid) vs. **SAD Box 6 (`Total Packages`)** | The sum of **Number of Packages in Container** across all rows in the **Declared Containers Grid** must equal **SAD Box 6 (`Total Packages`)** and the sum of packages across all items in **SAD Box 31**: $$\sum_{i=1}^{n} \text{Number of Packages in Container}_i = \text{SAD Box 6 (Total Packages)}$$ |
| **CNT-CF-03** | **Container Identification Number** & **Package Type Code** vs. **SAD Box 31 (`Packages and Description of Goods`)** | Every **Container Identification Number** entered in the **Containers Tab** automatically populates (or is cross-checked against) the `Container No(s).` sub-fields of **SAD Box 31**, and the **Package Type Code** (`CT`, `PK`, `PL`, `BG`) must match the package type declared for the corresponding **Item Number** in **SAD Box 31**. |
| **CNT-CF-04** | **Container Gross Weight (kg)** & **Container Tare Weight (kg)** vs. **SAD Box 35 (`Gross Mass (Kg)`)** | For every container row, **Container Gross Weight (kg)** must exceed **Container Tare Weight (kg)**, and the net cargo gross mass across all containers ($\sum (\text{Container Gross Weight} - \text{Container Tare Weight})$ or manifest cargo gross weight) must reconcile with the total **Gross Mass (Kg)** declared across all items in **SAD Box 35**. |
| **CNT-CF-05** | **Item Number** vs. **Number of Items** (**SAD Box 5**) | The **Item Number** in each container row must be either `0` (consolidated across multiple items) or a valid integer $1 \le \text{Item Number} \le \text{Number of Items}$. |

---

## 2. Cross-Module Validation with e-Manifest, Assessment Notice & Gate Control

| Rule ID | Cross-Checked Module | Validation Logic |
| :--- | :--- | :--- |
| **CNT-CF-06** | **Electronic Cargo Manifest (`e-Manifest` Bill of Lading)** | When a Bill of Lading (`B/L`) is linked in **SAD Box 40 (`Summary Declaration / Previous Document`)**, ASYCUDA World reconciles each **Container Identification Number**, **Container Size & Type Code**, and **Number of Packages in Container** against the carrier's manifest line before writing off the manifest (`tab-write-off`). |
| **CNT-CF-07** | **Assessment Notice (`Declaration Global Taxes Grid` - `SCF`)** | The count and **Container Size & Type Code** (`20'` vs. `40'`/`45'`) of unique containers in the **Declared Containers Grid** are used by the taxation engine to calculate the **Container Scanning Fee (`SCF`)** under Prakas No. 452 MEF.GDCE (`80,000 KHR` per 20-foot container and `128,000 KHR` per 40-foot/45-foot container). |
| **CNT-CF-08** | **Selectivity Control & Terminal Gate Pass (`Exit Note`)** | At **Sihanoukville Autonomous Port (`KHKOS`)** and **Phnom Penh Autonomous Port (`KHPAP`)**, the terminal gate system verifies that each physical container's **Container Identification Number** matches an assessed, paid, and released container in the **Declared Containers Grid** before permitting gate-out. |

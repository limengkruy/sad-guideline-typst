## General Rule
The **SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)** section is **strictly mandatory** whenever **SAD Box 19 (`Containerized Indicator`)** is set to **`1` (Containerized)**. Conversely, if the goods are transported as break-bulk, loose air cargo, bulk liquid/grain, or non-containerized road truck cargo (**SAD Box 19 = `0`**), the **Containers Tab** is not required and remains inactive.

---

## Field-by-Field Filling Conditions

| Field Title (EN) | Condition | Operational Rule |
| :--- | :--- | :--- |
| **Customs Office Code** | **System Auto-Populated** | Populated automatically from **SAD Box A**. |
| **Customs Office Name** | **System Auto-Populated** | Populated automatically from the GDCE office reference table. |
| **Model of Declaration** | **System Auto-Populated** | Populated automatically from **SAD Box 1 (Sub-box 1)**. |
| **General Regime** | **System Auto-Populated** | Populated automatically from **SAD Box 1 (Sub-box 2)**. |
| **Registration Year** | **System-Generated** | Populated upon official SAD registration (`YYYY`). |
| **Registration Serial** | **System-Generated** | Populated with `C` upon official SAD registration. |
| **Registration Number** | **System-Generated** | Sequential registration number (`C-Number`) assigned by the server. |
| **Registration Date** | **System-Generated** | Server date (`DD/MM/YYYY`) of SAD registration. |
| **Declarant Reference Year** | **System Auto-Populated** | Populated from **SAD Box 7**. |
| **Declarant Reference Number** | **System Auto-Populated** | Populated from **SAD Box 7**. |
| **Assessment Year** | **System-Generated** | Populated upon tax assessment (`YYYY`). |
| **Assessment Serial** | **System-Generated** | Populated with `A` upon tax assessment. |
| **Assessment Number** | **System-Generated** | Sequential assessment number (`A-Number`) assigned upon liquidation. |
| **Post Entry Amendment Number** | **System-Generated** | Defaults to `0` (increments to `1`, `2`, ... for Post-Entry amendments). |
| **Assessment Date** | **System-Generated** | Server date (`DD/MM/YYYY`) of tax assessment. |
| **Number of Items** | **System-Calculated** | Populated from **SAD Box 5**. |
| **Declarant Code** | **System Auto-Populated** | Populated from **SAD Box 14**. |
| **Declarant Name** | **System Auto-Populated** | Populated from **SAD Box 14**. |
| **Item Number** | **Mandatory (when Box 19 = `1`)** | Enter the item sequence number (`1`, `2`, ...) loaded in this container, or `0` if multiple items share the same container. |
| **Container Identification Number** | **Mandatory (when Box 19 = `1`)** | Enter the 11-character ISO 6346 container number exactly as shown on the Bill of Lading (`B/L`) and e-Manifest. |
| **Number of Packages in Container** | **Mandatory (when Box 19 = `1`)** | Enter the integer count of packages loaded inside this container. |
| **Package Type Code** | **Mandatory (when Box 19 = `1`)** | Select the UN/ECE Rec 21 package code (`CT`, `PK`, `PL`, `BG`, etc.) matching **SAD Box 31**. |
| **Container Size & Type Code** | **Mandatory (when Box 19 = `1`)** | Select the ISO container size/type code (`20GP`, `40GP`, `40HC`, `40RF`, etc.) from the reference list. |
| **Container Load Indicator (FCL/LCL)** | **Mandatory (when Box 19 = `1`)** | Select the container load status (`FCL` / `LCL` or `1/1` / `1/2`). |
| **Container Cargo Description** | **Mandatory (when Box 19 = `1`)** | Enter a concise description of the cargo stuffed in this container. |
| **Container Tare Weight (kg)** | **Mandatory (when Box 19 = `1`)** | Enter the empty container tare weight in kilograms (from the container CSC plate or B/L). |
| **Container Gross Weight (kg)** | **Mandatory (when Box 19 = `1`)** | Enter the total gross weight (`Tare Weight + Cargo Gross Weight`) or cargo gross weight in kilograms per port manifest convention. |
| **Declared Containers Grid** | **Mandatory (System Grid)** | Must contain at least 1 valid container row whenever **SAD Box 19 = `1`**. |

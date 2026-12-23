## Overview
The **SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)** section in the **Containers Tab (`tab-containers`)** of ASYCUDA World captures the complete unit-level inventory of all shipping containers carrying the goods declared in a Single Administrative Document (SAD). Whenever **SAD Box 19 (`Containerized Indicator`)** is set to **`1` (Containerized)**, ASYCUDA World activates the **Containers Tab** and requires the declarant to enter each container's ISO 6346 identification number, size/type code, FCL/LCL load status, allocated item number, package count and type, empty tare weight, and total gross weight.

## Core Operational and Customs Control Functions
1. **Electronic Cargo Manifest (`e-Manifest`) & Bill of Lading Reconciliation:** Automatically cross-checks the declared container numbers, package quantities, and gross weights against the electronic sea/river/dry-port manifest lodged by the shipping line or freight forwarder at ports such as **Sihanoukville Autonomous Port (`KHKOS` / `KHSHV`)**, **Phnom Penh Autonomous Port (`KHPAP`)**, and inland dry ports (`KHPNH`).
2. **Automated Calculation of Container Scanning Fees (`SCF`):** Supplies the exact count and ISO size (`20'` vs. `40'`/`45'`) of containers to the ASYCUDA World taxation engine so that the **Container Scanning Fee (`SCF`)** under **Prakas No. 452 MEF.GDCE** is automatically assessed in the **Declaration Global Taxes Grid** of the Assessment Notice.
3. **Non-Intrusive Inspection (NII / X-Ray Scanner) & Physical Inspection Targeting:** Enables the GDCE Risk Management and Selectivity engine to select specific containers for X-ray scanning or physical examination at the customs inspection yard.
4. **Automated Terminal Gate-Out / Exit Note Control:** Generates the container-specific release list required by port terminal operators and customs gate officers to issue the **Customs Exit Note (Delivery Order / Gate Pass)**.

---

## Sub-Fields and Placeholders Covered in This Section

### 1. Declaration & Assessment Identification Header (Auto-Populated)
- **Customs Office Code** & **Customs Office Name**: The customs office of declaration lodgement (from SAD Box A).
- **Model of Declaration** & **General Regime**: The declaration regime model (`IM`, `EX`, etc.) and 1-digit procedure code (`4`, `1`, `5`, `7`, `8`) from SAD Box 1.
- **Registration Year**, **Registration Serial**, **Registration Number**, & **Registration Date**: Official SAD registration reference (`C-Number` and date).
- **Declarant Reference Year** & **Declarant Reference Number**: Declarant's commercial tracking reference from SAD Box 7.
- **Assessment Year**, **Assessment Serial**, **Assessment Number**, **Post Entry Amendment Number**, & **Assessment Date**: Official tax assessment reference (`A-Number`, post-entry sequence, and date).
- **Number of Items**: Total commodity items declared in SAD Box 5.
- **Declarant Code** & **Declarant Name**: Licensed customs broker/declarant ID and legal name from SAD Box 14.

### 2. Container Entry Fields & Declared Containers Grid
- **Item Number**: The specific SAD commodity item line (`1`, `2`, ...) loaded inside the container (or `0` when a single container consolidates multiple declared items).
- **Container Identification Number**: The standard 11-character ISO 6346 container number (`4 uppercase letters + 6 digits + 1 check digit`, e.g., `MSKU4589123`).
- **Number of Packages in Container**: Integer count of packages loaded inside this container.
- **Package Type Code**: UN/ECE Recommendation 21 package type code (`CT`, `PK`, `PL`, `BG`, `DR`, etc.).
- **Container Size & Type Code**: ISO container size and equipment type code (`20GP`/`22G1`, `40GP`/`42G1`, `40HC`/`45G1`, `40RF`/`45R1`, etc.).
- **Container Load Indicator (FCL/LCL)**: Indicates whether the container is a Full Container Load (`FCL` / `1/1`) or Less than Container Load (`LCL` / `1/2`, etc.).
- **Container Cargo Description**: Brief commercial summary of the goods stuffed inside the container.
- **Container Tare Weight (kg)**: Empty weight of the container shell in kilograms (`Tare Weight`).
- **Container Gross Weight (kg)**: Combined weight of the empty container (`Tare Weight`) plus the gross weight of the cargo loaded inside in kilograms.
- **Declared Containers Grid**: Summary table listing all container records attached to the SAD.

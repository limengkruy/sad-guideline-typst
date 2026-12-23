## Overview
The **SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)** in the **Assessment Notice Tab (`tab-assessment-notice`)** of ASYCUDA World is the official statutory customs duty and tax liquidation invoice issued by the General Department of Customs and Excise of Cambodia (GDCE). Once a Single Administrative Document (SAD) has been registered (`C-Number`) and assessed (`A-Number`), the system compiles all item-level customs duties, excise taxes, Value Added Tax (VAT), and declaration-level administrative/scanning fees into this official document.

## Core Operational and Financial Functions
1. **Official Tax Liquidation Statement (`A-Number`):** Certifies the exact legal liability of the importer/exporter (`company-code` / `company-name`) and their authorized customs broker (`declarant-code` / `declarant-name`) in **Khmer Riel (KHR)**.
2. **Electronic Payment & Banking Instrument:** Serves as the authoritative billing reference presented to commercial partner banks or settled electronically via the **GDCE e-Payment System** (including **NBC Bakong** and real-time commercial bank gateways).
3. **Customs Receipt & Clearance Verification (`R-Number`):** Once payment is settled or covered by an approved security instrument, ASYCUDA World updates the **Payment Settlement Status** (`PAID` or `GUARANTEED`) and records the official **Customs Receipt Number** (`R-Number`), which is a mandatory prerequisite for issuing the **Release Order / Exit Note** at the port or border checkpoint.

---

## Sub-Fields and Placeholders Covered in This Section

### 1. Declaration & Customs Office Identification
- **Customs Office Code** & **Customs Office Name**: Identifies the GDCE customs office of lodgement and assessment (derived from SAD Box A).
- **Model of Declaration** & **General Regime**: Indicates the declaration model (`IM`, `EX`, etc.) and 1-digit general customs regime (`4`, `1`, `7`, `8`, etc.) from SAD Box 1.
- **Registration Year**, **Registration Serial**, **Registration Number**, & **Registration Date**: The official registration reference (`C-Number` and date) assigned when the SAD was registered.
- **Declarant Reference Year** & **Declarant Reference Number**: The declarant's internal commercial file reference from SAD Box 7.

### 2. Assessment, Post-Entry & Party Identification
- **Assessment Year**, **Assessment Serial**, **Assessment Number**, & **Assessment Date**: The official tax assessment/liquidation reference (`A-Number` and date) generated when the SAD is assessed.
- **Post Entry Amendment Number**: Sequence number (`0` for initial assessment; `1`, `2`, etc. for post-clearance amendments/re-assessments).
- **Number of Items**: Total number of commodity items (`SAD Box 5`) covered by the assessment.
- **Declarant Code** & **Declarant Name**: Licensed customs broker or declarant ID and registered name (from SAD Box 14).
- **Company Code (TIN)** & **Company Name**: Importer or exporter Taxpayer Identification Number (TIN) and legal name (from SAD Box 8 / Box 2).

### 3. Payment Method, Receipt & Statement References
- **Mode of Payment** & **Accounting Ledger Code**: Payment settlement method (e.g., `E-PAYMENT`, `CASH`, `BANK GUARANTEE`) and customs accounting ledger code (from SAD Box 48 / Box B).
- **Receipt Serial**, **Customs Receipt Number**, & **Receipt Date**: Official customs treasury receipt (`R-Number` and date) generated upon duty payment.
- **Assessment Statement Serial**, **Assessment Statement Number**, & **Assessment Statement Date**: Official statement reference (`S-Number` / statement tracking) associated with the assessment notice.

### 4. Tax Breakdown Grids & Summary Totals (in KHR)
- **Item-Level Taxes Grid**: Detailed breakdown per commodity item showing the tax code (`COP`, `SOP`, `VOP`, `AT`, `EXD`), tax base in KHR, applicable rate, and liquidated tax amount in KHR (aggregated from SAD Box 47 across all items).
- **Declaration Global Taxes Grid**: Declaration-level fees such as the **Customs Processing Fee (`CPF`)** and **Container Scanning Fee (`SCF`)** under Prakas No. 452 MEF.GDCE.
- **Total Global Taxes & Fees (KHR)**, **Total Items Duties & Taxes (KHR)**, & **Grand Total Assessed Amount Payable (KHR)**: System-calculated totals in Khmer Riel (KHR).
- **Payment Settlement Status** & **Amount for Payment Status in KHR**: Real-time indicator of whether the assessed total is `PAID`, `UNPAID`, `GUARANTEED`, or `EXEMPTED`, along with the corresponding KHR amount.

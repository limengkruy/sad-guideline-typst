The ASYCUDA World engine enforces strict cross-field and cross-tab integrity rules between the **SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)**, the **Main SAD Tab (`tab-sad`)**, and the **Valuation Note Tab (`tab-valuation-note`)**:

---

## 1. Reconciliation with SAD Box 47 (Calculation of Taxes) and Box B (Accounting Details)

| Rule ID | Cross-Checked Fields | Validation Logic |
| :--- | :--- | :--- |
| **AN-CF-01** | **Item-Level Taxes Grid** & **Total Items Duties & Taxes (KHR)** vs. **SAD Box 47 (Calculation of Taxes)** | Every item tax line in **SAD Box 47** with Method of Payment `MP = 1` (Cash/e-Payment Payable) must appear in the **Item-Level Taxes Grid**, and their sum must equal **Total Items Duties & Taxes (KHR)** exactly to the Riel. Duties with `MP = 2` (Exempted/Suspended under QIP, FTA, or Warehouse regimes) are excluded from the payable total. |
| **AN-CF-02** | **Declaration Global Taxes Grid** & **Total Global Taxes & Fees (KHR)** vs. **SAD Box 47 Global Fees** | Declaration-level fees such as the Customs Processing Fee (`CPF`) and Container Scanning Fee (`SCF`) under Prakas No. 452 MEF.GDCE must match the global tax total in **SAD Box 47**. |
| **AN-CF-03** | **Grand Total Assessed Amount Payable (KHR)** vs. **SAD Box B (Accounting Details)** | The **Grand Total Assessed Amount Payable (KHR)** (`total-general`) must equal the sum of **Total Items Duties & Taxes (KHR)** (`total-items-taxes`) plus **Total Global Taxes & Fees (KHR)** (`total-global-taxes`), and must match the total amount billed in **SAD Box B**. |

---

## 2. Chronological and Reference Integrity Rules

| Rule ID | Cross-Checked Fields | Validation Logic |
| :--- | :--- | :--- |
| **AN-CF-04** | **Registration Date** vs. **Assessment Date** vs. **Receipt Date** | Strict chronological order is enforced by the server: $$\text{Registration Date} \le \text{Assessment Date} \le \text{Receipt Date}$$ A payment receipt (`R-Number`) cannot be generated prior to tax assessment (`A-Number`). |
| **AN-CF-05** | **Payment Settlement Status** vs. **Receipt Serial**, **Customs Receipt Number**, & **Receipt Date** | - If **Payment Settlement Status** is `PAID`, then **Receipt Serial** (`R`), **Customs Receipt Number** (`> 0`), and **Receipt Date** MUST be populated, and must match **SAD Box B**. <br>- If **Payment Settlement Status** is `UNPAID`, the receipt fields remain empty/`0` and the system blocks issuance of the Customs Release Order / Exit Note. |
| **AN-CF-06** | **Number of Items** vs. **SAD Box 5 (Items)** | **Number of Items** on the Assessment Notice must equal the total number of declared items in **SAD Box 5** and the total number of item segments in the declaration. |
| **AN-CF-07** | **Company Code (TIN)** & **Declarant Code** vs. **SAD Box 8 / Box 2 / Box 14** | The taxpayer TIN (`Company Code (TIN)`) and broker ID (`Declarant Code`) on the Assessment Notice must match **SAD Box 8** (or **Box 2** for exports) and **SAD Box 14**, ensuring that the e-Payment debit or customs tax receipt is credited to the correct legal entity. |

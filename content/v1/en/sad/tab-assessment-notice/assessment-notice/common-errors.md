Below are the most frequent operational and reconciliation issues encountered with the **SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)** in ASYCUDA World, along with their root causes and corrective actions:

## Item-Level Taxes Grid

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **Exempted duties (`QIP` or `FTA`) are billed as payable (`MP = 1`) in the Item-Level Taxes Grid** | The declarant omitted the National Extended Procedure Code (Box 37 Sub-box 2, e.g., `001` for QIP), failed to enter the Preference Code in Box 36 (e.g., `ATIGA`), or failed to attach the approved Master List / Certificate of Origin in Box 44. | Request a declaration amendment before payment (or Post-Entry amendment) to correct Box 36, Box 37, and Box 44 so ASYCUDA World sets Method of Payment `MP = 2` (Suspended/Exempted) for the eligible tax lines. |
| **Unexpected higher tax base in KHR than commercial invoice value** | Missing freight/insurance apportionment on the Valuation Note (`FOB` term declared without freight/insurance in Boxes 17–22), or an official exchange rate update took effect on the date of registration. | Inspect the **Valuation Note Tab (`tab-valuation-note`)** to verify the CIF calculation and the official weekly GDCE exchange rate applied on the **Registration Date**. |

## Declaration Global Taxes Grid

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **Container Scanning Fee (`SCF`) or Customs Processing Fee (`CPF`) discrepancy** | The number of containers in the **Containers Tab (`tab-container`)** or Box 31 was entered incorrectly, causing the system to assess scanning fees for the wrong container count/size. | Verify the container list in the **Containers Tab** and ensure container sizes (`20'` vs. `40'`) match the Bill of Lading before assessment. |

## Grand Total Assessed Amount Payable (KHR)

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **e-Payment bank portal rejects payment due to amount mismatch** | The payer manually typed an approximate USD amount or omitted the **Total Global Taxes & Fees (KHR)** (`CPF`/`SCF`) when initiating payment, rather than querying the exact `A-Number` in KHR. | Always use the integrated **GDCE e-Payment / NBC Bakong** lookup by entering the **Customs Office Code**, **Assessment Year**, **Assessment Serial (`A`)**, and **Assessment Number**, and pay the exact **Grand Total Assessed Amount Payable (KHR)**. |

## Payment Settlement Status

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **Bank debited the importer's account, but Payment Settlement Status remains `UNPAID` and Customs Receipt Number is blank** | Real-time callback message between the partner bank gateway and the ASYCUDA World accounting server timed out, or payment was made after bank cut-off hours. | Check the e-Payment transaction status in the GDCE e-Payment portal and use the **"Synchronize / Query Payment Receipt"** function, or present the bank transaction reference to the Customs Accounting Section to trigger `R-Number` receipt synchronization. |

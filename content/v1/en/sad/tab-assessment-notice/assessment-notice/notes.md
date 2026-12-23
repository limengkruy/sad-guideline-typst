## 1. Mandatory Settlement in Khmer Riel (KHR)
- All customs duties, excise taxes, VAT, and administrative fees on the **SAD - Assessment Notice (`សេចក្តីជូនដំណឹងស្តីពីការកំណត់ពន្ធនិងអាករ`)** are liquidated and billed exclusively in **Khmer Riel (KHR)** based on the official weekly exchange rate published by the General Department of Customs and Excise (GDCE) and the National Bank of Cambodia (NBC) in effect on the **Registration Date**.
- When settling taxes via the **GDCE e-Payment System** (NBC Bakong or partner commercial banks), importers/brokers must pay the exact **Grand Total Assessed Amount Payable (KHR)** (`total-general`).

## 2. Role of the Assessment Notice in Tax Accounting (GDT VAT Input Credit)
- For Value Added Tax (`VOP`) registered taxpayers in Cambodia, the customs **Assessment Notice (`A-Number`)** paired with the official **Customs Payment Receipt (`R-Number`)** and the validated **SAD (`C-Number`)** serves as the statutory supporting documentation required by the **General Department of Taxation (GDT)** to claim the 10% import VAT input tax credit in monthly e-Filing tax returns.

## 3. Technical Note on Duplicate Statement Placeholders in `sad-template.json`
- In `sad-template.json` (lines 4494–4570), the three placeholders **`statement-serial`** (`Assessment Statement Serial`), **`statement-number`** (`Assessment Statement Number`), and **`statement-date`** (`Assessment Statement Date`) appear twice in the `placeholder` array because the printed HTML layout of `assessment-notice.html` renders the Statement Reference in two visual blocks (header summary and payment stub). In JSON payloads (`example/*.json`), each unique key (`statement-serial`, `statement-number`, `statement-date`) is included once.

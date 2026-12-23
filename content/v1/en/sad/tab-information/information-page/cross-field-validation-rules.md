All header fields on the **SAD - Information Page** are bound by strict cross-tab synchronization rules with the main SAD tab (`tab-sad`) and the **Assessment Notice Tab** (`tab-assessment-notice`).

## Key Cross-Field Validation Matrix

| Information Page Field Title | Synchronized SAD Box / Tab | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| `Customs Office Code` & `Customs Office Name` | **Box A - Office of Lodgement** (`tab-sad`) & **Assessment Notice** (`tab-assessment-notice`) | Must be 100% identical across `tab-sad`, `tab-assessment-notice`, and `tab-information`. |
| `Model of Declaration` & `General Regime` | **Box 1 - Declaration** (`Declaration Type Code` & `Customs Regime Code`) | `Model of Declaration` (`IM`/`EX`) and `General Regime` (`4`, `1`, `5`, `7`, `8`) must match Box 1 of the main SAD form. |
| `Registration Year`, `Registration Serial`, `Registration Number`, & `Registration Date` | **Box A - Office of Lodgement** (`Registration Number` & `Registration Date`) | Synchronized with the official `C-Number` assigned in Box A upon registration. |
| `Declarant Reference Year` & `Declarant Reference Number` | **Box 7 - Reference Number** (`Commercial Reference Number`) | Must match the year and internal reference number declared by the broker in Box 7. |
| `Assessment Year`, `Assessment Serial`, `Assessment Number`, `Post Entry Amendment Number`, & `Assessment Date` | **Box B - Accounting Details** (`tab-sad`) & **Assessment Notice** (`tab-assessment-notice`) | Synchronized with the official `A-Number` and post-entry amendment counter generated upon customs assessment. |
| `Number of Items` | **Box 5 - Items** (`Total Number of Items`) | Must equal the exact count of commodity item lines (`Box 32`) on the SAD. |
| `Declarant Code` & `Declarant Name` | **Box 14 - Declarant / Representative** | Must match the licensed customs broker or authorized declarant code and name in Box 14. |
| `Declaration Remarks & Instructions` | **Box 44 (`Item Remarks / Free Text`)** & **Attached Document Tab** (`tab-attached-document`) | Any GDCE approval letters, QIP Master Lists, or ministerial exemption letters cited in `Declaration Remarks & Instructions` must also be formally listed and uploaded in `tab-attached-document` / `tab-scanned-document`. |

## Header Fields vs. Free-Text Remarks Field

On the **SAD - Information Page**, the 18 header identification fields are **system-synchronized** with the main SAD tab (`tab-sad`), whereas the **Declaration Remarks & Instructions** field is **conditionally required or optional** depending on the operational scenario.

### Header Identification Fields (`Customs Office Code` through `Declarant Name`)

| Field Group | Sub-Field Titles | Filling Status | Condition and System Behavior |
| :--- | :--- | :--- | :--- |
| **Office & Regime Identification** | `Customs Office Code`, `Customs Office Name`, `Model of Declaration`, `General Regime` | **Auto-Populated (Mandatory on SAD)** | Automatically synchronized from **Box A** and **Box 1** of the main SAD form as soon as the declaration header is created. |
| **Declarant & Item Summary** | `Declarant Reference Year`, `Declarant Reference Number`, `Number of Items`, `Declarant Code`, `Declarant Name` | **Auto-Populated (Mandatory on SAD)** | Automatically synchronized from **Box 5**, **Box 7**, and **Box 14** of the main SAD form. |
| **Registration Details (`C-Number`)** | `Registration Year`, `Registration Serial`, `Registration Number`, `Registration Date` | **System-Generated Upon Registration** | Blank/zero in local draft mode; automatically populated by ASYCUDA World at the moment the SAD is officially registered. |
| **Assessment Details (`A-Number`)** | `Assessment Year`, `Assessment Serial`, `Assessment Number`, `Post Entry Amendment Number`, `Assessment Date` | **System-Generated Upon Assessment** | Blank/zero prior to assessment; automatically populated by ASYCUDA World when the declaration is liquidated/assessed (`A-Number`). |

### Declaration Remarks & Instructions

| Operational Scenario | Filling Status | When to Complete `Declaration Remarks & Instructions` |
| :--- | :--- | :--- |
| **Standard Commercial Import / Export Without Special Conditions** | **Optional (May be left blank `""` or used for summary notes)** | If all transaction details fit within the standard SAD boxes and Box 44 item remarks, this field may remain empty (`""`) or record a concise consignment summary. |
| **Duty/Tax Exemption Under QIP Master List, Diplomatic Status, or Special Government Project** | **Recommended / Required by Practice** | Record the full reference of the MEF/GDCE tax exemption letter, CDC QIP Master List approval, or diplomatic protocol note that applies across the entire declaration. |
| **Split Consignment / Partial Arrival on Multiple Trucks or Vessels** | **Mandatory when applicable** | Explain the total contract/B/L quantity, the portion covered by the current SAD, and cross-references to related partial SADs. |
| **Request for Joint On-Site / Factory Inspection (`ត្រួតពិនិត្យក្រៅទីលានគយ`)** | **Mandatory when applicable** | Record the GDCE authorization letter number and factory warehouse address where joint physical inspection is requested. |
| **Post-Entry Amendment (`Post Entry Amendment Number > 0`)** | **Mandatory** | State the exact legal and factual reason for the post-clearance amendment, along with the GDCE approval reference and the fields modified. |

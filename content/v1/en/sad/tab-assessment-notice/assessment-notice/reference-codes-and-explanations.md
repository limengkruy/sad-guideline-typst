## 1. Document Serial Letters on the Assessment Notice
| Serial Code | Field Location | Meaning and Operational Stage |
| :--- | :--- | :--- |
| **`C`** | **Registration Serial** | **Registered Customs Declaration (`C-Number`):** Assigned when the declarant formally lodges and registers the SAD on ASYCUDA World. |
| **`A`** | **Assessment Serial** | **Assessed / Liquidated Declaration (`A-Number`):** Assigned when the customs system (or assessing officer) validates and liquidates the duties, taxes, and fees payable. |
| **`R`** | **Receipt Serial** | **Official Customs Payment Receipt (`R-Number`):** Assigned when the assessed duties and taxes are settled via e-Payment or at the customs cashier. |
| **`S`** | **Assessment Statement Serial** | **Assessment Statement Reference (`S-Number`):** Assigned to track the official printed/electronic assessment statement notice. |

---

## 2. Standard Cambodian Duty, Tax & Fee Codes (`Item-Level Taxes Grid` & `Declaration Global Taxes Grid`)
| Tax Code | English Name | Khmer Name | Calculation Formula (Standard Import) |
| :--- | :--- | :--- | :--- |
| **`COP`** | **Customs Duty (Import Duty)** | ពន្ធគយនាំចូល | $\text{CIF Customs Value (KHR)} \times \text{Tariff Rate } (0\%, 7\%, 15\%, 35\%)$ |
| **`AT`** | **Additional Tax (Petroleum)** | ពន្ធបន្ថែមលើផលិតផលប្រេងកាត | $\text{Quantity (Liters)} \times \text{Specific Rate per Liter}$ |
| **`SOP`** | **Special Tax (Excise Tax)** | អាករពិសេស | $(\text{CIF Value} + \text{COP} + \text{AT}) \times \text{Special Tax Rate}$ |
| **`VOP`** | **Value Added Tax (VAT)** | អាករលើតម្លៃបន្ថែម | $(\text{CIF Value} + \text{COP} + \text{AT} + \text{SOP}) \times 10\%$ |
| **`EXD`** | **Export Duty** | អាករនាំចេញ | $\text{FOB Export Value (KHR)} \times \text{Export Duty Rate}$ |
| **`CPF`** | **Customs Processing Fee** | កម្រៃសេវារដ្ឋបាលគយ | Fixed fee per declaration/container under Prakas No. 452 MEF.GDCE (e.g., `60,000 KHR` for standard full declaration). |
| **`SCF`** | **Container Scanning Fee** | កម្រៃសេវាស្កែនកុងតឺន័រ | Applicable container scanning fee in KHR under Prakas No. 452 MEF.GDCE (e.g., `80,000 KHR` per 20' container / `128,000 KHR` per 40' container). |

---

## 3. Method of Payment (`MP`) Codes in the Tax Grids
| MP Code | Description | Effect on **Grand Total Assessed Amount Payable (KHR)** |
| :--- | :--- | :--- |
| **`1`** | **Cash / Electronic Payment (Payable)** | **Included (`+`)** in `Total Items Duties & Taxes (KHR)` and `Grand Total Assessed Amount Payable (KHR)`. Must be paid before cargo release. |
| **`2`** | **Suspended / Exempted (Tax Relief / Guarantee)** | **Excluded (`0`)** from immediate cash payment (used for QIP Master List exemptions under `CPC 4000`/`5100`, diplomatic exemptions, or bonded warehousing `IM 7` covered by guarantee). |

---

## 4. Payment Settlement Status (`Payment Settlement Status`) Codes
| Status Value | Meaning | Customs Clearance Implication |
| :--- | :--- | :--- |
| **`PAID`** | Full assessed amount has been settled and an official `R-Number` receipt has been generated. | Cargo is eligible for selectivity release / issuance of the Customs Exit Note. |
| **`UNPAID`** | Assessment Notice (`A-Number`) has been issued, but payment has not yet been received. | Cargo release is blocked until payment is confirmed via e-Payment or cashier. |
| **`GUARANTEED`** | Duties and taxes are secured by an approved Bank Guarantee, Deposit, or Transit/Warehouse Bond (`IM 7` / `IM 8`). | Conditional release for transit, warehousing, or temporary admission is permitted. |
| **`PARTIALLY PAID`** | Only a portion of the assessed amount has been settled (e.g., following a post-entry reassessment where additional duty remains due). | Cargo or post-entry clearance remains on hold until the remaining balance in **Amount for Payment Status in KHR** is settled. |

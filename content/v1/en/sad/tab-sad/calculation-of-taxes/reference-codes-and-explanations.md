### 1. ASYCUDA World Tax Type Codes in Item Tax Assessment Grid

| Tax Type Code (`type`) | Official Tax Name | Statutory Tax Base Formula | Typical Rates in Cambodia |
| :--- | :--- | :--- | :--- |
| `COP` (or `CD`) | **Customs Duty (Import Duty)** | $\text{Tax Base} = \text{Customs Value (Box 46 in KHR)}$ | `0%`, `7%`, `15%`, `35%` (MFN), or preferential FTA rate (`0%`–`5%`, etc.) |
| `SOP` (or `ST`) | **Special Tax (Excise Tax)** | $\text{Tax Base} = \text{Customs Value (Box 46)} + \text{COP}$ | `0%`, `5%`, `10%`, `15%`, `20%`, `25%`, `30%`, `35%`, `45%`–`70%` (vehicles, beverages, tobacco, electronics, fuel) |
| `AT` | **Additional Tax on Petroleum Products** | $\text{Tax Base} = \text{Quantity in Liters (Box 41)}$ | Specific rate: `$0.02 / Liter` (Gasoline) or `$0.04 / Liter` (Diesel), converted to `KHR` via Box 23 |
| `VOP` (or `VAT`) | **Value Added Tax (VAT)** | $\text{Tax Base} = \text{Customs Value (Box 46)} + \text{COP} + \text{SOP} + \text{AT}$ | `10%` (Standard single rate) or `0%` (exempted agricultural inputs / exports) |
| `EXP` (or `ED`) | **Export Duty / Export Tax** | $\text{Tax Base} = \text{FOB Export Customs Value (Box 46 in KHR)}$ | `0%` (most exports), or progressive/specific rates (`2%`, `5%`, `10%`, `15%`, `20%`, `50%`) on natural rubber, semi-processed wood, stone, and sand |

---

### 2. Mode of Payment (`MP`) Codes (`mp` & `total-tax-mp`)

| Mode of Payment Code | Meaning | Operational Application |
| :--- | :--- | :--- |
| `"1"` | **Payable (Cash / Electronic Payment / Bank Settlement)** | Duties and taxes that must be paid by the importer/exporter (or debited from a prepayment/deferred account in Box 48) before customs release. Included in **Total Item Taxes Payable (KHR)**. |
| `"0"` | **Exempted / State Burden (Impôt à la charge de l'État) / Suspended** | Duties and taxes exempted under QIP Master List (`030`/`032`), Diplomatic (`010`), Government Project (`020`), or suspended under Bonded Warehousing (`7100`) / Temporary Admission (`5100`). Excluded from **Total Item Taxes Payable (KHR)**. |

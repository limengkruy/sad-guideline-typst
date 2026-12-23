## Mandatory Status Across All Regimes

Both sub-fields of **Box 37 (Customs Procedure)** are **strictly mandatory** for every item line on every SAD (`IM`, `EX`, and `TR` declarations). No item line can be validated or registered in **ASYCUDA World** without a valid 4-digit extended procedure code and a valid 3-digit national procedure code.

| Declaration Category | `Extended Procedure Code (4-digit)` | `National Procedure Code (3-digit)` |
| :--- | :--- | :--- |
| **Direct Commercial Import (Duty Paid)** | **Mandatory** (e.g., `4000`) | **Mandatory** (`000`) |
| **QIP / Statutory Duty-Exempt Import** | **Mandatory** (e.g., `4000` or `5100`) | **Mandatory** (Specific 3-digit exemption code, e.g., `030`, `032`) |
| **Entry into Customs Bonded Warehouse** | **Mandatory** (e.g., `7100`) | **Mandatory** (e.g., `000`) |
| **Clearance from Bonded Warehouse (`Ex-Warehouse`)** | **Mandatory** (e.g., `4071` for home use or `3071` for re-export) | **Mandatory** (`000` or applicable exemption code) |
| **Outright Permanent Export** | **Mandatory** (e.g., `1000`) | **Mandatory** (`000` or specific QIP/export code) |
| **Re-Export After Inward Processing / Temporary Admission** | **Mandatory** (e.g., `3051`, `1051`, or `3053`) | **Mandatory** (Matching national procedure code) |
| **Customs Transit (`IM 8` / `TR`)** | **Mandatory** (e.g., `8000`) | **Mandatory** (`000`) |

---

## Sub-Field Filling Conditions

### Extended Procedure Code (4-digit)

1. **Consistency with Box 1 (Declaration Model)**: The first digit of `Extended Procedure Code (4-digit)` must match the declaration model in **Box 1** (`1`, `2`, `3` for `EX` declarations; `4`, `5`, `6`, `7` for `IM` declarations; `8` for `TR` / `IM 8` transit declarations).
2. **Prior Procedure Linkage (Digits 3–4)**: Whenever digits 3–4 are not `00` (for example, `4071`, `4053`, `3051`, `3071`), a valid previous SAD registration reference must be entered in **Box 40 (Transport Document / Previous Declaration)** to acquit the suspense regime.

### National Procedure Code (3-digit)

1. **Standard vs. Exempt Taxation**: Enter `000` whenever standard customs duties and taxes apply without any national statutory or investment exemption.
2. **Pre-Authorized Exemption Requirement**: A non-`000` exemption code (such as QIP Master List relief, diplomatic relief, humanitarian aid relief, or government public project relief) may only be entered if the importer holds an active, unexpired authorization registered in ASYCUDA World (e.g., an approved CDC/GDCE Master List quota on the Cambodia National Single Window) and attaches it in **Box 44 / Attached Document**.

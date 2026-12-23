This section details the step-by-step method for registering supporting documents and performing license/quota write-offs in the **SAD - Attached Document** tab, along with the validation rules enforced by ASYCUDAWorld.

---

## Step-by-Step Filling Method

### Step 1: Review System-Generated Mandatory Document Rows
1. After completing the main SAD Header and Item Segments (especially **Box 33 Commodity Code**, **Box 36 Preference**, and **Box 37 Procedure Code**), navigate to the **Attached Document** tab.
2. ASYCUDAWorld automatically pre-populates rows in the **Attached Supporting Documents List** for all documents required by the tariff and procedure rules, showing their **Associated Item Number**, **Attached Document Code**, and **Attached Document Type Name**.

### Step 2: Enter Document Reference Numbers and Issue Dates
1. Select each row in the **Attached Supporting Documents List** (or add an additional document row using **Attached Document Code**).
2. In **Attached Document Reference Number**, type the exact official reference printed on the document (e.g., `INV-2026-08841`, `BL-COSU63918274`, `CO-D-2026-TH-009182`).
3. In **Attached Document Issue Date**, enter the document's issuance date in `DD/MM/YYYY` format (must not be later than the SAD Registration Date).

### Step 3: Complete License / Permit Write-Off Fields (When Applicable)
1. When attaching an electronic permit, license, or QIP Master List managed through ASYCUDAWorld / Cambodia National Single Window (`NSW`):
   - Enter the exact line item number from the approved license in **License / Permit Line Item Number** (e.g., `1`, `2`, `3`).
   - Verify or enter the approved commodity name in **License Item Description**.
   - Enter the exact quantity or value to be deducted for this shipment in **License Written-Off Value Amount**.
   - Select or verify the unit of measurement in **License Deduction Unit of Measurement** (e.g., `KGM`, `NMB`, `LTR`, `USD`) matching the unit specified on the license.
2. Confirm that the entry appears accurately in the **Attached Supporting Documents List** grid and upload the corresponding PDF scan in the **Scanned Document** tab.

---

## Field-Level Data Validation Table

| Sub-Element | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Customs Office Code** | Text | 5 uppercase alphanumeric (`[A-Z0-9]{5}`) | Read-only; synchronized with Box A. |
| **Customs Office Name** | Text | Up to 50 characters | Read-only; auto-populated from Customs Office Code. |
| **Model of Declaration** | Text | 2 uppercase letters (`IM`, `EX`, etc.) | Read-only; synchronized with Box 1 (first subdivision). |
| **General Regime** | Text | 1 digit (`1`–`9`) | Read-only; synchronized with Box 1 (second subdivision). |
| **Registration Year** | Number | 4-digit year (`YYYY`) | System-generated upon registration. |
| **Registration Serial** | Text | 1 uppercase letter (`C`, etc.) | System-generated upon registration. |
| **Registration Number** | Number | Integer `(1..999999)` | System-generated sequential registration number. |
| **Registration Date** | Text | Date (`DD/MM/YYYY`) | System-generated registration date. |
| **Declarant Reference Year** | Number | 4-digit year (`YYYY`) | Synchronized with Box 7. |
| **Declarant Reference Number** | Text | Up to 35 characters | Synchronized with Box 7. |
| **Assessment Year** | Number | 4-digit year (`YYYY`) | System-generated upon assessment. |
| **Assessment Serial** | Text | 1 uppercase letter (`A`, etc.) | System-generated upon assessment. |
| **Assessment Number** | Number | Integer `(1..999999)` | System-generated sequential assessment number. |
| **Post Entry Amendment Number** | Number | Integer `(0..99)` | `0` for initial assessment; increments for post-entry amendments. |
| **Assessment Date** | Text | Date (`DD/MM/YYYY`) | System-generated assessment date. |
| **Number of Items** | Number | Integer `(1..999)` | Synchronized with Box 5. |
| **Declarant Code** | Text | Alphanumeric code | Synchronized with Box 14. |
| **Declarant Name** | Text | Up to 70 characters | Synchronized with Box 14. |
| **Associated Item Number** | Number | Integer `(0..999)` | `0` for general header-level attachment; `1..N` (where `N = Number of Items`) for item-specific attachment. |
| **Attached Document Code** | Text | 3 to 6 alphanumeric characters | Must be a valid code in the GDCE ASYCUDAWorld Attached Document Reference Table. |
| **Attached Document Type Name** | Text | Up to 70 characters | Auto-populated from Attached Document Code. |
| **Attached Document Reference Number** | Text | Up to 35 characters | Mandatory for every registered document row; cannot be blank or placeholder punctuation (`-`, `N/A`). |
| **Attached Document Issue Date** | Text | Date (`DD/MM/YYYY`) | Mandatory; must be a valid calendar date `<= Registration Date`. |
| **License / Permit Line Item Number** | Number | Integer `(0..999)` | Mandatory (`> 0`) when Attached Document Code is a quota/write-off license; must exist on the referenced license. |
| **License Item Description** | Text | Up to 100 characters | Auto-populated or entered to match the license line item description. |
| **License Written-Off Value Amount** | Number | Decimal `(15,3)` | Mandatory (`> 0`) for quota/write-off licenses; must not exceed the remaining unutilized balance on the license line item. |
| **License Deduction Unit of Measurement** | Text | Up to 5 characters | Must match the UOM defined on the license line item (`KGM`, `NMB`, `LTR`, `USD`, etc.). |
| **Attached Supporting Documents List** | List / Array | Structured grid rows | Must contain all mandatory and conditional document rows with complete reference numbers and dates. |

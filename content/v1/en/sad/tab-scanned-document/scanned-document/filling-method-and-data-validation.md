This section explains how to prepare, name, upload, and verify electronic supporting documents in the **SAD - Scanned Document** tab of ASYCUDAWorld.

---

## Step-by-Step Filling Method

### Step 1: Prepare Digital Scans According to GDCE Standards
1. Scan each original supporting document (Commercial Invoice, Packing List, Bill of Lading / Air Waybill, Certificate of Origin, Permit, etc.) in **PDF format (`.pdf`)** (or supported image formats `.jpg` / `.png` where permitted).
2. Recommended scanning settings:
   - **Resolution:** `200 DPI` to `300 DPI` (ensuring all stamps, signatures, HS codes, and fine print on Certificates of Origin and Bills of Lading are sharp and readable).
   - **Color Mode:** Color scan (`24-bit color`) is strongly recommended for **Certificates of Origin (C/O)** and **Official Permits/Stamps** so customs officers can verify authentic ink stamps and security features; grayscale (`8-bit`) is acceptable for multi-page Packing Lists.
   - **File Naming Convention:** Use clear, descriptive ASCII file names without special characters (e.g., `INV-SH-2026-0994.pdf`, `BL-COSU6391827410.pdf`, `CO-FORME-E26440182930112.pdf`).

### Step 2: Upload Files to the Scanned Electronic Files List
1. Open the **Scanned Document** tab on the SAD.
2. Verify that the header identification fields (**Customs Office Code**, **Model of Declaration**, **General Regime**, **Declarant Reference Number**, **Declarant Code**, and **Company Code (TIN)**) are automatically synchronized from the main SAD.
3. Click the upload/attach action in the **Scanned Electronic Files List** grid, select the document category/reference corresponding to the row in the **Attached Document** tab, and browse to select the prepared `.pdf` file from your workstation.
4. Repeat for each required supporting document until all rows in the **Attached Supporting Documents List** have their corresponding digital file listed in **Scanned Electronic Files List**.
5. Click the preview/open icon on each uploaded row in **Scanned Electronic Files List** to confirm that the file opens without corruption and that all pages are oriented upright.

---

## Field-Level Data Validation Table

| Sub-Element | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Customs Office Code** | Text | 5 uppercase alphanumeric (`[A-Z0-9]{5}`) | Read-only; synchronized with Box A. |
| **Customs Office Name** | Text | Up to 50 characters | Read-only; auto-populated from Customs Office Code. |
| **Model of Declaration** | Text | 2 uppercase letters (`IM`, `EX`, etc.) | Read-only; synchronized with Box 1. |
| **General Regime** | Text | 1 digit (`1`–`9`) | Read-only; synchronized with Box 1. |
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
| **Declarant Name** | Text | Up to 70 characters | Synchronized with Box 14. |
| **Declarant Code** | Text | Alphanumeric code | Synchronized with Box 14. |
| **Company Code (TIN)** | Text | Up to 18 characters | Synchronized with Box 8 (Imports) or Box 2 (Exports). |
| **Scanned Electronic Files List** | List / Array | Structured file attachment objects | Each entry must reference a valid non-empty `.pdf`/`.jpg`/`.png` file within the ASYCUDAWorld file size limit (typically $\le 5\text{ MB}$ per file) and correspond to a registered document. |

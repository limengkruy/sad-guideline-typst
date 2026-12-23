Below are the most common errors encountered in the **SAD - Scanned Document** tab during ASYCUDAWorld declaration processing and how to prevent them.

---

## Error 1: Uploading Illegible, Low-Resolution, or Cropped Scans

- **Symptom:** The uploaded PDF in **Scanned Electronic Files List** is scanned at very low resolution (`< 100 DPI`), skewed/cut off at the margins, or missing the reverse side ("Overleaf Notes" / third-party invoicing endorsement) of a Preferential Certificate of Origin (`Form D`, `Form E`, `Form RCEP`).
- **Impact:** The Customs Verification Officer cannot verify the authenticity or contents of the document, resulting in an immediate query, suspension of preferential tariff treatment, or requirement to present physical original documents at the customs office.
- **How to Fix:** Always scan documents at `200–300 DPI` in full page size (`A4`), include both front and back pages where endorsements or seals appear, and preview every file before submitting the SAD.

---

## Error 2: Uploading the Wrong File or Mismatched Document Reference

- **Symptom:** A declarant accidentally uploads a PDF belonging to a previous shipment (or uploads the Packing List twice while omitting the Commercial Invoice) in **Scanned Electronic Files List**.
- **Impact:** Immediate discrepancy flagged during Yellow/Red lane documentary audit, delaying customs release and requiring formal re-upload/amendment.
- **How to Fix:** Use clear, reference-based file names (e.g., `INV_SH_2026_0994.pdf`) and verify that every file in **Scanned Electronic Files List** matches the exact **Attached Document Reference Number** declared on the **Attached Document** tab.

---

## Error 3: Password-Protected or Corrupted PDF Files

- **Symptom:** An uploaded PDF file (such as an encrypted bank slip, freight invoice, or digital invoice) requires a password to open or fails to render in ASYCUDAWorld's built-in viewer.
- **Impact:** Customs officers cannot open the file, halting the verification workflow.
- **How to Fix:** Always save/print documents as standard, unencrypted PDF files (`PDF/A` or standard `PDF 1.4+` without open passwords) and test-open each file after uploading.

---

## Error 4: Using Invalid Special Characters in Uploaded File Names

- **Symptom:** Uploading a file named `Invoice #123/2026 (Final & Signed).pdf` containing `#`, `/`, or `&` characters.
- **Impact:** Upload failure or broken file download links inside the ASYCUDAWorld client.
- **How to Fix:** Use only alphanumeric ASCII characters, hyphens (`-`), and underscores (`_`) in file names (e.g., `INV-123-2026-FINAL.pdf`).

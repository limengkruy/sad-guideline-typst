Below are the most frequent operational and validation errors encountered in the **SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)** section of ASYCUDA World, along with their root causes and solutions:

## CVDS Valuation Approval Ruling Number

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **System rejects the CVDS ruling number ("Ruling not found or expired")** | The declarant mistyped the format of the **CVDS Valuation Approval Ruling Number** or attempted to use an Advance Valuation Ruling whose validity period has expired. | Verify the exact reference string and validity period on the official GDCE Valuation Approval Letter / Advance Ruling before lodging the declaration. |
| **Declared unit price in SAD Box 42 / Box 46 does not match the approved CVDS ruling** | The declarant linked a valid **CVDS Valuation Approval Ruling Number**, but declared a lower unit price or omitted an Article 8 addition (such as royalty or assist) required by the ruling. | Ensure that the item price (`Box 42`), valuation adjustment (`Box 45`), and valuation method (`Box 43`) strictly reflect the conditions of the linked CVDS ruling. |

## Valuation Ruling Approval Date

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **Date format validation error** | Entering `YYYY-MM-DD` or `MM/DD/YYYY` instead of `DD/MM/YYYY`. | Always enter **Valuation Ruling Approval Date** in `DD/MM/YYYY` format (e.g., `12/10/2026`). |

## Importer Code (TIN)

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **TIN mismatch between CVDS approval record and SAD Box 8** | A customs broker attempted to reuse a CVDS valuation approval issued to Company A for a shipment imported by Company B. | CVDS Valuation Approvals and Advance Rulings are strictly entity-specific. Ensure **Importer Code (TIN)** in the CVDS tab and **SAD Box 8** match the importer TIN named on the valuation approval. |

## CVDS Supporting Documents Grid

| Common Error / Symptom | Root Cause | Corrective Action |
| :--- | :--- | :--- |
| **Valuation query delayed in Yellow/Red Lane due to incomplete supporting evidence** | When challenged on a low declared invoice price under Method 1, the declarant listed only the Commercial Invoice in the **CVDS Supporting Documents Grid** without providing the Sales Contract, Bank Remittance (`T/T` / `L/C`), or Manufacturer Price List. | Populate the **CVDS Supporting Documents Grid** with objective financial and commercial documents (Sales Contract, Bank Transfer Slip, Price Catalog) and upload the scanned PDF copies in the **Scanned Documents Tab (`tab-scanned-document`)**. |

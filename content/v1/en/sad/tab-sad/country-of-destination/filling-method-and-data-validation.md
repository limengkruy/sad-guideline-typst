Declarants complete **17 - Country of Destination** primarily by selecting the appropriate 2-letter ISO code in **Country of Destination Code (17a)**:

### Country of Destination Name

- **Entry Method:** Auto-populated and read-only in the ASYCUDA World interface once **Country of Destination Code (17a)** is selected.
- **Data Type and Format:** Uppercase English country name string (`text`, such as `"CAMBODIA"`, `"UNITED STATES"`, `"GERMANY"`, `"JAPAN"`).

### Country of Destination Code (17a)

- **Entry Method:** Select from the ASYCUDA World country reference dropdown list or enter the 2-letter ISO code manually.
- **Data Type and Format:** 2-character uppercase alphabetic string (`text`, `^[A-Z]{2}$`) conforming to ISO 3166-1 alpha-2.
- **Procedure-Specific Rules:**
  - **Import Regimes (`IM 4`, `IM 5`, `IM 6`, `IM 7`):** Select `"KH"` (`"CAMBODIA"`).
  - **Export Regimes (`EX 1`, `EX 2`, `EX 3`):** Select the 2-letter ISO code of the final country where the exported goods are to be delivered and used (as shown in the final place of delivery on the Bill of Lading / Air Waybill, Commercial Invoice, and Certificate of Origin). Do not enter an intermediate transshipment country if the goods are only changing vessels or aircraft there without entering commerce.
  - **Transit Regimes (`IM 8` / `TT`/`TR`):** Select the final country of destination of the transit movement (`"KH"` for inward transit terminating inside Cambodia, or the foreign destination country code for international transit passing through Cambodia to a third country).

### Destination Region Code

- **Entry Method:** Manual entry or dropdown selection when applicable; otherwise leave blank (`""`).
- **Data Type and Format:** Alphanumeric text code (`text`). Leave empty (`""`) unless specifically required by GDCE instructions.
- **Pre-Submission Verification:** For export declarations, cross-check **Country of Destination Code (17a)** against the consignee country in **2 - Exporter/Consignor** / **8 - Importer/Consignee**, the final destination on the transport document, and any export Certificate of Origin (`Form D`, `Form A`, `Form N`).

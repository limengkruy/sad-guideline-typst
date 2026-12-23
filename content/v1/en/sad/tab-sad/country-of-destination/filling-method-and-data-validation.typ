Declarants complete #strong[17 - Country of Destination] primarily by selecting the appropriate 2-letter ISO code in #strong[Country of Destination Code (17a)]:

=== Country of Destination Name
- #strong[Entry Method:] Auto-populated and read-only in the ASYCUDA World interface once #strong[Country of Destination Code (17a)] is selected.
- #strong[Data Type and Format:] Uppercase English country name string (`text`, such as `"CAMBODIA"`, `"UNITED STATES"`, `"GERMANY"`, `"JAPAN"`).

=== Country of Destination Code (17a)
- #strong[Entry Method:] Select from the ASYCUDA World country reference dropdown list or enter the 2-letter ISO code manually.
- #strong[Data Type and Format:] 2-character uppercase alphabetic string (`text`, `^[A-Z]{2}$`) conforming to ISO 3166-1 alpha-2.
- #strong[Procedure-Specific Rules:]
  - #strong[Import Regimes (`IM 4`, `IM 5`, `IM 6`, `IM 7`):] Select `"KH"` (`"CAMBODIA"`).
  - #strong[Export Regimes (`EX 1`, `EX 2`, `EX 3`):] Select the 2-letter ISO code of the final country where the exported goods are to be delivered and used (as shown in the final place of delivery on the Bill of Lading / Air Waybill, Commercial Invoice, and Certificate of Origin). Do not enter an intermediate transshipment country if the goods are only changing vessels or aircraft there without entering commerce.
  - #strong[Transit Regimes (`IM 8` / `TT`/`TR`):] Select the final country of destination of the transit movement (`"KH"` for inward transit terminating inside Cambodia, or the foreign destination country code for international transit passing through Cambodia to a third country).

=== Destination Region Code
- #strong[Entry Method:] Manual entry or dropdown selection when applicable; otherwise leave blank (`""`).
- #strong[Data Type and Format:] Alphanumeric text code (`text`). Leave empty (`""`) unless specifically required by GDCE instructions.
- #strong[Pre-Submission Verification:] For export declarations, cross-check #strong[Country of Destination Code (17a)] against the consignee country in #strong[2 - Exporter/Consignor] / #strong[8 - Importer/Consignee], the final destination on the transport document, and any export Certificate of Origin (`Form D`, `Form A`, `Form N`).

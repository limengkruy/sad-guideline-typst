Because **Total Number of Items** is dynamically maintained by ASYCUDA World, proper completion depends on accurately creating and managing the individual commodity item segments (`32 - Item No.`) in the declaration:

### Total Number of Items

- **Entry Method:** System-calculated and read-only in electronic declarations (automatically updated as item segments are added, imported via XML/spreadsheet, or deleted).
- **Data Type and Format:** Positive integer (`number`). Every valid customs declaration must contain at least `1` declared item.
- **Rules for Separating vs. Grouping Items:** Under Prakas No. 1447 MEF.BK, goods in a consignment must be declared as separate SAD items (increasing **Total Number of Items**) whenever they differ in:
  - 8-digit AHTN tariff classification (**33 - Commodity Code**);
  - Country of origin (**34 - Country of Origin Code**);
  - Customs procedure and national extended procedure code (**37 - Procedure**);
  - Preferential tariff treatment (**36 - Preference**) or quota applicability (**39 - Quota**); or
  - Applicable duty, excise (`Special Tax`), or VAT rates.
- **Pre-Submission Verification:** Before validating and registering the SAD, compare **Total Number of Items** against the line items on the commercial invoice, packing list, and any CNSW/QIP Master List or Certificate of Origin (`e-Form D`) to confirm that all distinct tariff items are accounted for and no extra blank item tabs remain open.

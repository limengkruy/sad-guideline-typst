Declarants must complete #strong[11 - Trading Country] by verifying the domicile of the commercial counterparty on the Commercial Invoice and Sales Contract:

=== Trading Country Code
- #strong[Entry Method:] Select from the ASYCUDA World country reference dropdown list or enter the 2-letter code manually.
- #strong[Data Type and Format:] 2-character uppercase alphabetic string (`text`, `^[A-Z]{2}$`) conforming to the ISO 3166-1 alpha-2 standard (for example, `"SG"`, `"HK"`, `"CN"`, `"TH"`, `"VN"`, `"US"`, `"JP"`).
- #strong[Determination Rule:]
  - #strong[For Imports (`IM`):] Enter the country where the commercial seller / invoice issuer is established as shown on the Commercial Invoice header and banking payment instructions.
  - #strong[For Exports (`EX`):] Enter the country where the foreign buyer / purchaser paying for the goods is domiciled, even if the goods are consigned to a third-country logistics hub in #strong[17 - Country of Destination].

=== Regional / State Code
- #strong[Entry Method:] Manual entry or selection from the reference sub-list when applicable; otherwise leave blank (`""`).
- #strong[Data Type and Format:] Alphanumeric text code (`text`). In standard Cambodian SAD declarations, no sub-national code is required and this field remains empty (`""`).
- #strong[Pre-Submission Verification:] Compare #strong[Trading Country Code] against the seller/buyer address on the Commercial Invoice and check whether Box 7 ("Third-Party Invoicing") is ticked on any accompanying preferential Certificate of Origin (`Form D`, `Form E`, `Form AK`, etc.).

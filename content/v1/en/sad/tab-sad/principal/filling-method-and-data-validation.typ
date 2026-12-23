== Step-by-Step Filling Guide
=== Principal Identification Code
+ For a Customs Transit declaration (`IM 8` / `TR 8`, CPC `8000` in #strong[Box 37]), navigate to #strong[Box 50] and enter or select from the autocomplete list the registered TIN or GDCE transit operator code of the Principal (e.g., `"KHTIN-L001-901234567"` or `"TR-PRIN-0042"`).
+ For non-transit declarations (`IM 4`, `EX 1`, etc.), leave blank (`""`).

=== Principal Name & Address
+ Verify that the system automatically populates the Principal's registered legal name and full address upon entering `Principal Identification Code`.
+ If manual entry is permitted for an ad-hoc transit authorization, enter the full legal name and street address in uppercase characters.

=== Authorized Representative Name
+ Enter the full name (and title/broker license ID if applicable) of the authorized representative signing on behalf of the Principal (e.g., `"SOK CHANDARA - LICENSED BROKER #0142"`).

=== Place of Transit Declaration Signature
+ Enter the name of the city, port, or border checkpoint where the transit declaration is lodged and signed (e.g., `"SIHANOUKVILLE"`, `"BAVET"`, `"POIPET"`, `"PHNOM PENH"`).

=== Date of Transit Declaration Signature
+ Enter or select from the calendar widget the date of signature in `DD/MM/YYYY` format (e.g., `"22/10/2026"`).

#divider()

== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field], [System Validation Check], [Error / Rejection Behavior],),
    table.hline(),
    [#strong[`Principal Identification Code`]], [Mandatory when #strong[Box 1] is `TR` / `IM 8` or #strong[Box 37] is `80xx`. Must exist in the active GDCE registered trader/broker/carrier reference table.], [Hard error: `"Principal code required for transit declaration"` or `"Invalid Principal Code"`.],
    [#strong[`Principal Name & Address`]], [Must be non-empty whenever `Principal Identification Code` is populated.], [Hard error if left blank on a transit SAD.],
    [#strong[`Authorized Representative Name`]], [Must be non-empty on transit declarations.], [Blocks validation if omitted on a transit SAD.],
    [#strong[`Place of Transit Declaration Signature` & `Date of Transit Declaration Signature`]], [Both must be populated on transit declarations; date must follow `DD/MM/YYYY` format and not be a future date (`<= Registration Date`).], [Hard error if missing or invalid date format.],
    [#strong[Non-Transit Regime Rule]], [Must remain blank (`""`) when the declaration is not a transit regime.], [System disables or rejects Box 50 entries on standard `IM 4` / `EX 1` declarations.],
  )]
  , kind: table
  )

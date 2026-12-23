When lodging a declaration for an occasional importer or exporter, each field in #strong[9 - Occasional Consignee/Exporter] must be completed accurately from the individual's original identity document and supporting records. For regular commercial declarations with a registered company TIN, leave all five fields empty (`""`).

=== Financial Settlement Code
Select the applicable #strong[Financial Settlement Code] from the ASYCUDA World dropdown list indicating how the occasional transaction or customs settlement is financed (or whether it involves a no-foreign-exchange personal shipment, cash settlement, or bank transfer as configured in the GDCE reference table).

=== Nationality / Country Code
Select the two-letter ISO 3166-1 alpha-2 country code (`text`, 2 uppercase letters) from the dropdown list representing the nationality of the occasional trader (for example, `KH` for a Cambodian citizen, `JP` for a Japanese national, `US` for a United States national, or `FR` for a French national). The system validates the code against the ISO country table.

=== Identity Document Number
Manually enter the exact serial or document number of the occasional trader's official identification document (`text`, alphanumeric string preserving any leading zeros):

- For Cambodian citizens: Enter the 9-digit Cambodian National Identity Card number or valid Cambodian Passport number.
- For foreign nationals: Enter the valid foreign Passport number or diplomatic/official ID card number.
  Avoid inserting spaces or special punctuation marks unless part of the official document number.

=== ID Validity / Expiry Date
Enter or select the expiration date of the declared identity document in `DD/MM/YYYY` calendar format (for example, `14/08/2030`). ASYCUDA World validates that the date is a valid calendar date and that the identity document has not expired as of the declaration registration date (#strong[Register Date] in Box A).

=== Occasional Trader Address & Info
Manually enter the occasional trader's full legal name (matching the passport or national ID card), complete residential or local street address in Cambodia (house number, street, Sangkat/commune, Khan/district, and province/capital), and active contact telephone number. Before submitting the declaration, verify that a clear scanned copy of the passport or national ID card is uploaded and referenced in the `Attached Document` / `Scanned Document` tabs.

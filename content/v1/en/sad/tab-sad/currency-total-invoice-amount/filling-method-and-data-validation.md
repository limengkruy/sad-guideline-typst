### Invoice Currency Code (Sub-box 1)

- **Entry Method & Format:** Select the standard three-letter uppercase ISO 4217 currency code (`text`, 3 uppercase alphabetic characters) from the ASYCUDA World dropdown list matching the currency shown on the Commercial Invoice (for example, `"USD"`, `"EUR"`, `"CNY"`, `"THB"`, `"JPY"`, or `"KHR"`).
- **Multiple Invoices in Different Currencies:** If a consignment is covered by multiple commercial invoices denominated in different currencies, convert the secondary invoice amounts using the official GDCE customs exchange rates on the date of registration or declare in the primary settlement currency in accordance with GDCE valuation instructions so that a single consistent **Invoice Currency Code (Sub-box 1)** is used for the SAD header.
- **Validation:** ASYCUDA World validates the code against the active GDCE currency table and automatically populates the corresponding official exchange rate to `KHR` in Box 23 (`23 - Exchange Rate`).

### Total Commercial Invoice Amount (Sub-box 2)

- **Entry Method & Format:** Enter manually (or verify the value transferred from the `Valuation Note` tab) the total commercial invoice amount as a positive numeric value (`number`, supporting up to 2 decimal places, such as `48500.00` or `125430.50`). Do not type currency symbols (`$`, `€`, `¥`) or thousand-separator commas when entering raw numeric data.
- **Reconciliation Rule:** The value in **Total Commercial Invoice Amount (Sub-box 2)** must equal the exact mathematical sum of the `Item Price` (Box 42) across all declared items (`Item 1 + Item 2 + ... + Item N`) and match the total invoice amount in the `Valuation Note` header (`valuation-note-general-segment`).
- **Validation:** Must be a positive number (`> 0`). Zero or negative values are rejected.

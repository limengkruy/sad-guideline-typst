### Example 3: Invalid Missing Transport Document and Malformed Date (`example3.json`)

**Scenario (Invalid Input):** A declarant leaves **Transport Document / Previous Declaration No.** empty `""`, enters an invalid date `"2026-99-99"` in **Transport Document Issue Date**, and enters an invalid line indicator `"-99"` in **Split / Line Indicator (S/L)**. ASYCUDA World rejects the declaration because a valid manifest waybill or previous declaration reference is mandatory for every item.

- **Transport Document / Previous Declaration No.:** `""` *(Invalid - mandatory field)*
- **Transport Document Issue Date:** `2026-99-99` *(Invalid date format)*
- **Split / Line Indicator (S/L):** `-99` *(Invalid indicator)*

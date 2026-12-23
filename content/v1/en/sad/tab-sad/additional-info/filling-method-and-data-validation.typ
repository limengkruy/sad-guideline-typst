== Step-by-Step Filling Guide
=== License / Permit Reference Number
+ Verify that the electronic LPCO or CDC/GDCE Master List has been approved in the #strong[Cambodia National Single Window (CNSW)] and transmitted to #strong[ASYCUDA World].
+ Enter or select from the autocomplete list the exact registered license/permit reference number (e.g., `ML-2026-CDC-00482` or `LPCO-MAFF-2026-09112`). If no license/quota write-off applies, leave blank (`""`).

=== Deducted Value from License
+ When a license reference is entered in `License / Permit Reference Number`, enter the exact monetary value to be deducted for this item line (matching the currency and value basis of the license, e.g., `48500.00`).
+ Enter `0` if no license applies or if the license is tracked exclusively by physical quantity.

=== Deducted Quantity from License
+ When a license reference is entered in `License / Permit Reference Number`, enter the exact quantity of goods to be deducted from the license quota for this item line (e.g., `12000` kg or `500` units).
+ Enter `0` if no license applies or if the license is tracked exclusively by monetary value.

=== Value Detail Item Code
+ Leave blank (`""`) for standard commercial declarations, or select the applicable valuation detail code if instructed by GDCE.

=== Attached Document Code
+ Open the #strong[Attached Document] tab (or item-level attached document selector) and select the official 3-digit document type codes for all documents supporting this item line (e.g., `001` for Commercial Invoice, `861` / `003` for Certificate of Origin, `851` for Import Permit, `911` for QIP Master List).

=== Previous Document Reference
+ Enter any supplementary prior administrative or customs reference number if applicable; otherwise leave blank (`""`).

=== Additional Warehouse Code
+ Select the secondary licensed bonded warehouse code from the reference table only if applicable; otherwise leave blank (`""`).

=== Reserved Regulatory Field
+ Leave blank (`""`) unless a specific regulatory code is mandated by a GDCE technical instruction.

=== Item Remarks / Free Text
+ Type concise, factual remarks explaining any special regulatory treatment, exemption basis, or shipment details relevant to the item line (up to the character limit of Box 44 free text).

#divider()

== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field], [System Validation Check], [Error / Rejection Behavior],),
    table.hline(),
    [#strong[`License / Permit Reference Number`]], [Cross-checked against the ASYCUDA World / CNSW active license database for the declared TIN (#strong[Box 8] / #strong[Box 2]), validity period, and 8-digit HS code (#strong[Box 33]).], [Hard error: `"License not found, expired, or TIN/HS mismatch"` if invalid.],
    [#strong[`Deducted Value from License` & `Deducted Quantity from License`]], [Must be non-negative numbers (`>= 0`) and cannot exceed the remaining unacquitted balance on the referenced license/Master List in the #strong[Write Off] tab.], [Hard error: `"Insufficient license balance"` if the requested deduction exceeds remaining quota.],
    [#strong[`Attached Document Code`]], [Must exist in the GDCE Attached Document Reference Table and satisfy mandatory document rules triggered by #strong[Box 33] (restricted HS), #strong[Box 36] (FTA C/O), and #strong[Box 37] (exemption CPC).], [Hard error: `"Mandatory attached document missing"` if a required document code is omitted.],
  )]
  , kind: table
  )

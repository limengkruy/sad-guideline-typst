Declarants must select the appropriate single-digit numeric codes in #strong[Primary Transaction Code (Sub-box 1)] and #strong[Secondary Transaction Code (Sub-box 2)] from the ASYCUDA World reference table based on the commercial contract or invoice:

=== Primary Transaction Code (Sub-box 1)
- #strong[Entry Method:] Select from the dropdown reference list in ASYCUDA World or enter the single-digit integer manually.
- #strong[Data Type and Format:] Single-digit positive integer (`number`, `1` to `9`).
- #strong[Selection Logic:]
  - Select `1` for transactions involving an actual or intended transfer of ownership against financial compensation (outright purchase/sale).
  - Select `2` for the return of previously imported/exported goods or free-of-charge replacement of returned/defective goods.
  - Select `3` for transactions involving transfer of ownership without financial compensation (free-of-charge aid, gifts, donations, or samples).
  - Select `4` or `5` for operations with a view to processing under contract (`CMT` / inward or outward processing without transfer of ownership) or repair.
  - Select `6` for temporary movements such as operational leasing, rental, or loan.

=== Secondary Transaction Code (Sub-box 2)
- #strong[Entry Method:] Select from the dropdown reference list or enter the single-digit integer manually.
- #strong[Data Type and Format:] Single-digit non-negative integer (`number`, `0` to `9`).
- #strong[Selection Logic:] Enter `0` for a standard transaction within the selected primary category, or select the specific 2nd-digit sub-code (`1`--`9`) defined in the GDCE ASYCUDA World lookup list.
- #strong[Pre-Submission Verification:] Ensure that the combination of #strong[Primary Transaction Code (Sub-box 1)] and #strong[Secondary Transaction Code (Sub-box 2)] matches both the terms of payment on the Commercial Invoice (`Proforma Invoice` vs. `Commercial Invoice`) and the valuation method in #strong[43 - Valuation Method].

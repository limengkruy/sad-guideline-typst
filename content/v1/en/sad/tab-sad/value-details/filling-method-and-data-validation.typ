=== Total Value Adjustments (KHR)
#strong[Total Value Adjustments (KHR)] is a read-only numeric field (`number`) populated automatically by ASYCUDA World in Cambodian Riel (`KHR`). Declarants do not type into this field directly; instead, its value is derived by entering the underlying cost components in the #strong[Valuation Note] tab (`SAD - Valuation Note - General Segment` and `Valuation Note - Item Segment`).

To ensure that the system calculates #strong[Total Value Adjustments (KHR)] accurately, follow these steps and validation checks:

+ #strong[Enter Delivery Terms and Invoice Amount First:] Complete `20 - Delivery Terms (Incoterms)` and `22 - Currency and Total Invoice Amount` on the main SAD form.
+ #strong[Complete the Valuation Note Tab:] Open the #strong[Valuation Note] tab and enter all applicable external freight, insurance, internal freight, other dutiable additions, or allowable deductions in their actual billing currencies. ASYCUDA World multiplies each foreign-currency adjustment by its corresponding official customs exchange rate and sums the net total in `KHR` into #strong[Total Value Adjustments (KHR)].
+ #strong[Verify Technical and Numerical Constraints:]
  - #strong[Data Type & Currency Unit:] Numeric value expressed in Cambodian Riel (`KHR`), rounded in accordance with ASYCUDA World's national monetary unit rounding rules.
  - #strong[Sign & Value Range:] Typically `0` or a positive number representing net additions (`Freight + Insurance + Other Additions - Deductions`) on `FOB`, `EXW`, or `CFR` imports. It may be `0` on `CIF` imports with no extra adjustments, or negative only in the specific case where verified allowable deductions exceed additions (for example, deducting post-entry inland transport included in a `DDP` or `DAP` invoice price).
+ #strong[Pre-Submission Verification:] Before registering the SAD, compare #strong[Total Value Adjustments (KHR)] against the manual sum of your freight invoice, marine insurance certificate, and any other adjustment documents converted into `KHR` at the official GDCE exchange rate.

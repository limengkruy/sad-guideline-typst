ASYCUDA World validates Box 48 (#strong[48 - Deferred Payment]) against trader identification, tax calculation, and accounting fields across the SAD:

+ #strong[Box 48 vs. Box 8 (`importer-consignee`), Box 2 (`exporter-consignor`), & Box 14 (`declarant`):]
  - Any account entered in #strong[Deferred / Prepayment Account Reference] is strictly bound in `ACC.TAB` to the Tax Identification Number (TIN) of the account holder. ASYCUDA World rejects the declaration if a declarant enters a prepayment or credit account belonging to an unrelated company not declared in Box 2, Box 8, or Box 14.
+ #strong[Box 48 vs. Box 47 (`calculation-of-taxes` --- 47 - Calculation of Taxes) & Assessment Notice (`tab-assessment-notice`):]
  - When #strong[Deferred / Prepayment Account Reference] is populated, ASYCUDA World checks at the moment of assessment that:
    $ upright("Available Account Balance (KHR)") gt.eq sum upright("Total Item Taxes Payable (Box 47)") + upright("Global Fees (KHR)") $
  - If the available balance or credit ceiling is insufficient, ASYCUDA World blocks assessment/release with an `"Insufficient prepayment/credit account balance"` error until the account is topped up or Box 48 is cleared for direct `e-Payment`.
+ #strong[Box 48 vs. Box B (`accounting-details` --- B - Accounting Details):]
  - When taxes and fees are debited from the account declared in Box 48, ASYCUDA World automatically generates the accounting debit reference and receipt details in #strong[Box B (`accounting-details`)] and on the #strong[Assessment Notice (`tab-assessment-notice`)].

ASYCUDA World validates Box 42 (#strong[42 - Item Price]) against header invoice totals, exchange rates, delivery terms, valuation adjustments, and customs value calculations:

+ #strong[Sum of Box 42 Across All Items vs. Box 22 (`currency-total-invoice-amount` --- 22 - Currency and Total Invoice Amount):]
  - The sum of #strong[Item Commercial Price (Foreign Currency)] across all item lines ($i = 1 dots.h N$) must equal the #strong[Total Commercial Invoice Amount (Sub-box 2)] in Box 22:
    $ sum_(i = 1)^N upright("Box 42")_i = upright("Box 22 (Sub-box 2)") $
  - If there is even a `0.01` rounding discrepancy between the sum of Box 42 and Box 22, ASYCUDA World blocks registration/assessment with an `"Invoice amount mismatch"` error.
+ #strong[Box 42 vs. Box 23 (`exchange-rate` --- 23 - Exchange Rate) & Box 20 (`delivery-terms` --- 20 - Delivery Terms (Incoterms)):]
  - ASYCUDA World converts #strong[Item Commercial Price (Foreign Currency)] into Khmer Riel (`KHR`) by multiplying Box 42 by the official GDCE #strong[Exchange Rate] in Box 23.
  - Depending on the #strong[Incoterms Code (Sub-box 1)] in Box 20 (e.g., `FOB`, `EXW`, `FCA` vs. `CIF`, `CIP`), ASYCUDA World adds or deducts apportioned freight, insurance, and other valuation adjustments on the #strong[Valuation Note (`tab-valuation-note`)] to compute the final dutiable customs value in Box 46.
+ #strong[Box 42 vs. Box 46 (`statistical-value` --- 46 - Statistical / Customs Value):]
  - For an import under `CIF` terms with no additional adjustments on the Valuation Note:
    $ upright("Box 46 (KHR)") = upright("Box 42 (Foreign Currency)") times upright("Box 23 (Exchange Rate)") $
  - For an import under `FOB` or `EXW` terms where international freight and insurance are added on the Valuation Note:
    $ upright("Box 46 (KHR)") > upright("Box 42 (Foreign Currency)") times upright("Box 23 (Exchange Rate)") $
+ #strong[Box 42 vs. Box 41 (`supplementary-units`) / Box 38 (`net-mass`) & CVDS Tab (`tab-cvds`):]
  - ASYCUDA World divides #strong[Item Commercial Price (Foreign Currency)] in Box 42 by the quantity in Box 41 (or net weight in Box 38) to verify the declared unit price against the Customs Valuation Database System (`tab-cvds`).

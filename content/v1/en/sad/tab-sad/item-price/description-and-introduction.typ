Box 42 (#strong[42 - Item Price]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system records the commercial invoice price allocated to each individual commodity item line, expressed in the foreign (or local) invoice currency declared in Box 22 (#strong[22 - Currency and Total Invoice Amount]).

=== Sub-fields Overview
+ #strong[Item Commercial Price (Foreign Currency)] (`number`):
  - A positive decimal number (up to 2 decimal places) representing the total commercial invoice value of the specific item line ($upright("Unit Price") times upright("Quantity")$) in the currency specified in Box 22 (`Invoice Currency Code (Sub-box 1)`).

=== Purpose and Operational Role
- #strong[Item-Level Customs Valuation Base:] Serves as the starting point on the #strong[Valuation Note (`tab-valuation-note`)] for computing the item's dutiable/statistical customs value in Khmer Riel (`KHR`) in Box 46 (#strong[46 - Statistical / Customs Value]).
- #strong[Invoice Reconciliation:] ASYCUDA World enforces a strict mathematical reconciliation requiring that the sum of #strong[Item Commercial Price (Foreign Currency)] across all item lines on the SAD equals the #strong[Total Commercial Invoice Amount (Sub-box 2)] declared in Box 22:
  $ sum_(i = 1)^N upright("Box 42 (Item Commercial Price)")_i = upright("Box 22 (Total Commercial Invoice Amount)") $
- #strong[Proportional Apportionment of Valuation Adjustments:] When invoice-level additions or deductions (such as insurance, loading charges, royalties, or discounts) are apportioned by value across a multi-item SAD, ASYCUDA World uses each item's share of Box 42 ($upright("Box 42")_i div upright("Box 22")$) as the allocation weight.

#block[
#block[
Important

]
#strong[Synchronization Between Box 42 and the Valuation Note (`tab-valuation-note`):]
In ASYCUDA World, #strong[Item Commercial Price (Foreign Currency)] in Box 42 and the `Invoice Amount` field on the Item Valuation Note (`tab-valuation-note`) are synchronized. Any update to the item invoice price on the Valuation Note updates Box 42 automatically, and recalculates the item's dutiable customs value in Box 46 (`Statistical / Customs Value`) and tax assessment in Box 47 (`Calculation of Taxes`).

]
=== Additional Operational Guidance
+ #strong[Grouping Multiple Invoice Lines Under One SAD Item Line:]
  - When a commercial invoice contains multiple models or sizes of the same product that share the exact same 8-digit HS code (Box 33), Country of Origin (Box 34a), Tariff Preference (Box 36), and Customs Procedure (Box 37), and are not subject to separate model-specific CVDS benchmarks or vehicle VIN registration, they may be consolidated into a single SAD item line. In that case, #strong[Item Commercial Price (Foreign Currency)] in Box 42 is the exact sum of the grouped invoice line totals, and the itemized breakdown is attached in the Packing List / Invoice and Valuation worksheet.
+ #strong[Trade Discounts Shown on the Commercial Invoice:]
  - Legitimate unconditional commercial discounts granted prior to valuation and clearly shown on the Commercial Invoice are reflected in the net invoice line amount entered in Box 42 (or deducted explicitly via the Valuation Note discount field, depending on how Box 22 is declared).

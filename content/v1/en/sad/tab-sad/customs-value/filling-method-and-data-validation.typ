== How ASYCUDA World Calculates Box 46
=== Dutiable Customs Value (KHR)
Because #strong[Dutiable Customs Value (KHR)] is a system-calculated field, declarants ensure its accuracy by properly completing its upstream valuation inputs:

+ #strong[Step 1 --- Verify Header Currency and Exchange Rate (Boxes 22 & 23):]
  - Confirm that the foreign currency code in Box 22 (`Invoice Currency Code`, e.g., `USD`) matches the commercial invoice and that Box 23 (`Exchange Rate`, e.g., `4100`) displays the official GDCE exchange rate in effect on the date of SAD registration.
+ #strong[Step 2 --- Verify Incoterms and Valuation Note (Box 20 & `tab-valuation-note`):]
  - Check Box 20 (`Incoterms Code`, e.g., `FOB`, `CIF`, `EXW`, `CFR`).
  - If the invoice is `FOB` or `EXW` on an import declaration, enter the external freight, insurance, and any other dutiable additions in the #strong[Valuation Note] (`tab-valuation-note`) so ASYCUDA World apportions those costs across each item line.
+ #strong[Step 3 --- Enter Item Commercial Price in Box 42:]
  - Enter the item's invoice price in foreign currency in Box 42 (`Item Commercial Price (Foreign Currency)`).
+ #strong[Step 4 --- Verify System Calculation in Box 46:]
  - Trigger the ASYCUDA World valuation calculation (`Check` / `Calculate`). The system applies the formula:
    $ upright("Dutiable Customs Value (KHR)") = (upright("Item Invoice Value in KHR") times upright("Adjustment Factor (Box 45)")) + upright("Apportioned Freight (KHR)") + upright("Apportioned Insurance (KHR)") + upright("Other Additions (KHR)") - upright("Allowable Deductions (KHR)") $
  - Verify that the resulting whole-number `KHR` amount displayed in #strong[Dutiable Customs Value (KHR)] matches your pre-lodgement CIF/FOB calculation worksheet.

== Data Format and Technical Validation Rules
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Attribute], [Specification],),
    table.hline(),
    [#strong[Field Label (EN)]], [`Dutiable Customs Value (KHR)`],
    [#strong[Field Label (KH)]], [`តម្លៃគិតពន្ធគយ / តម្លៃស្ថិតិ (គិតជារៀល)`],
    [#strong[Data Type]], [Positive numeric value (`number`, rounded to integer `KHR` in standard ASYCUDA assessment)],
    [#strong[Currency Unit]], [Always #strong[Khmer Riel (`KHR`)]],
    [#strong[Minimum Value]], [Must be strictly greater than zero (`> 0`)],
    [#strong[Entry Mode]], [System-calculated and auto-populated from Box 42, Box 23, Box 45, and `tab-valuation-note`],
  )]
  , kind: table
  )

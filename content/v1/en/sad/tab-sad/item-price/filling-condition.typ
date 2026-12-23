#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Item Commercial Price (Foreign Currency)]], [#strong[Mandatory]], [Required for #strong[every item] on all import (`IM`), export (`EX`), and transit (`TR`) declarations in ASYCUDA World.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[Single-Item Declaration:]
  - #strong[Item Commercial Price (Foreign Currency)] in Box 42 must be identical to the #strong[Total Commercial Invoice Amount (Sub-box 2)] in Box 22.
+ #strong[Multi-Item Declaration:]
  - Enter the exact commercial invoice line amount for each HS commodity item in the invoice currency declared in Box 22.
  - If multiple commercial invoice lines share the exact same 8-digit HS code, Country of Origin (Box 34a), Tariff Preference (Box 36), and Customs Procedure (Box 37) and are grouped into a single SAD item line, enter the #strong[sum of those grouped invoice lines] in #strong[Item Commercial Price (Foreign Currency)].
+ #strong[Non-Sale / Free-of-Charge Consignments (Samples, Gifts, Warranty Replacements, Temporary Admission):]
  - Enter the fair market / customs valuation amount for the item as stated on the Pro-forma Invoice or Valuation Statement in the currency declared in Box 22. Zero (`0`) or negative values are never permitted.

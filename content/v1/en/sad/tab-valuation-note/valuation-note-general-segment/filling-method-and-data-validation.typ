This guide explains how to complete each field of the #strong[SAD - Valuation Note - General Segment] in ASYCUDAWorld and details the data types, formatting rules, and mathematical validations enforced by the system.

#divider()

== Step-by-Step Filling Method
=== Calculation Working Mode
+ Select the calculation mode code (`0`, `1`, or `2`) from the lookup list in the top-left corner of the Valuation Note General Segment:
  - Enter `1` (or `2` depending on office configuration for value/weight proration) when entering lump-sum freight, insurance, other costs, or deductions on the General Segment so ASYCUDAWorld automatically distributes them across all declaration items.
  - Enter `0` when no header-level apportionment is required (for example, pure `CIF` invoices with no adjustments, or declarations where costs are entered manually on each item's Valuation Note).

=== Total Invoice Amount (Foreign Currency), Invoice Currency Code, Invoice Exchange Rate, and Total Invoice Amount in KHR
+ These four fields synchronize automatically from #strong[Box 22] (Currency and Total Amount Invoiced) and #strong[Box 23] (Exchange Rate) on the main SAD header.
+ Verify that `Total Invoice Amount in KHR` equals:
  $ upright("Total Invoice Amount in KHR") = upright("round") (upright("Total Invoice Amount (Foreign Currency)") times upright("Invoice Exchange Rate")) $

=== External Freight Amount (Foreign Currency), External Freight Currency Code, External Freight Exchange Rate, and External Freight Amount in KHR
+ Under `EXW`, `FCA`, `FAS`, or `FOB` delivery terms, enter the total international freight charge shown on the Bill of Lading, Air Waybill, or freight invoice in #strong[External Freight Amount (Foreign Currency)].
+ Enter the 3-letter ISO 4217 currency code (e.g., `USD`) in #strong[External Freight Currency Code].
+ ASYCUDAWorld automatically retrieves the official GDCE exchange rate into #strong[External Freight Exchange Rate] and calculates #strong[External Freight Amount in KHR].

=== Internal Freight Amount (Foreign Currency), Internal Freight Currency Code, Internal Freight Exchange Rate, and Internal Freight Amount in KHR
+ Leave blank (`0.00`) for standard imports where all external transport up to the Cambodian border or port is already captured in External Freight or the CIF invoice.
+ If separate dutiable inland transport charges apply, enter the amount in #strong[Internal Freight Amount (Foreign Currency)] and select the 3-letter currency code in #strong[Internal Freight Currency Code]\; the system populates the exchange rate and KHR amount automatically.

=== Insurance Premium Amount (Foreign Currency), Insurance Currency Code, Insurance Exchange Rate, and Insurance Amount in KHR
+ Under `EXW`, `FCA`, `FAS`, `FOB`, `CFR`, or `CPT` terms, enter the cargo insurance premium from the insurance policy/certificate in #strong[Insurance Premium Amount (Foreign Currency)].
+ Enter the 3-letter currency code (e.g., `USD`) in #strong[Insurance Currency Code].
+ ASYCUDAWorld populates #strong[Insurance Exchange Rate] and computes #strong[Insurance Amount in KHR].

=== Other Costs / Additions (Foreign Currency), Other Costs Currency Code, Other Costs Exchange Rate, and Other Costs in KHR
+ If dutiable additions (such as `EXW` pick-up/loading fees, packing, commissions, royalties, or assists) apply to the consignment, enter the aggregate foreign currency value in #strong[Other Costs / Additions (Foreign Currency)] and its 3-letter currency code in #strong[Other Costs Currency Code].
+ The system populates #strong[Other Costs Exchange Rate] and calculates #strong[Other Costs in KHR].

=== Deductions Amount (Foreign Currency), Deductions Currency Code, Deductions Exchange Rate, and Deductions Amount in KHR
+ If permissible deductions apply (such as documented post-importation inland delivery inside Cambodia included in a `DAP`/`DDP` invoice), enter the deductible amount in #strong[Deductions Amount (Foreign Currency)] and its 3-letter currency code in #strong[Deductions Currency Code].
+ The system populates #strong[Deductions Exchange Rate] and calculates #strong[Deductions Amount in KHR].

=== Total Consignment Gross Mass (kg), Incoterms Code, Named Place of Delivery, Total Added Costs in KHR, and Total CIF Customs Value in KHR
+ Verify that #strong[Total Consignment Gross Mass (kg)] matches the total gross weight of the shipment (sum of Box 35 across all items).
+ Confirm that #strong[Incoterms Code] and #strong[Named Place of Delivery] match Box 20.
+ Review #strong[Total Added Costs in KHR] and #strong[Total CIF Customs Value in KHR] before validating the declaration.

#divider()

== Field-Level Data Validation Table
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Calculation Working Mode]], [Text / Code], [1 character (`0`, `1`, `2`)], [Must be a valid ASYCUDAWorld valuation working mode code.],
    [#strong[Total Invoice Amount (Foreign Currency)]], [Number], [Decimal `(15,2)`], [Must be `> 0.00` and equal to Box 22 Total Invoice Amount.],
    [#strong[Invoice Currency Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Must be a valid ISO 4217 currency code active in the GDCE exchange rate table.],
    [#strong[Invoice Exchange Rate]], [Number], [Decimal `(12,4)`], [Read-only system rate from the official GDCE weekly/daily rate table for the registration date.],
    [#strong[Total Invoice Amount in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `Total Invoice Amount (Foreign Currency) × Invoice Exchange Rate`.],
    [#strong[External Freight Amount (Foreign Currency)]], [Number], [Decimal `(15,2)`], [Must be `>= 0.00`. If `> 0`, currency code is mandatory.],
    [#strong[External Freight Currency Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Valid ISO 4217 code; required when External Freight Amount `> 0`.],
    [#strong[External Freight Exchange Rate]], [Number], [Decimal `(12,4)`], [System-populated from GDCE exchange rate table.],
    [#strong[External Freight Amount in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `External Freight Amount × External Freight Exchange Rate`.],
    [#strong[Internal Freight Amount (Foreign Currency)]], [Number], [Decimal `(15,2)`], [Must be `>= 0.00`. If `> 0`, currency code is mandatory.],
    [#strong[Internal Freight Currency Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Valid ISO 4217 code; required when Internal Freight Amount `> 0`.],
    [#strong[Internal Freight Exchange Rate]], [Number], [Decimal `(12,4)`], [System-populated from GDCE exchange rate table.],
    [#strong[Internal Freight Amount in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `Internal Freight Amount × Internal Freight Exchange Rate`.],
    [#strong[Insurance Premium Amount (Foreign Currency)]], [Number], [Decimal `(15,2)`], [Must be `>= 0.00`. If `> 0`, currency code is mandatory.],
    [#strong[Insurance Currency Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Valid ISO 4217 code; required when Insurance Premium Amount `> 0`.],
    [#strong[Insurance Exchange Rate]], [Number], [Decimal `(12,4)`], [System-populated from GDCE exchange rate table.],
    [#strong[Insurance Amount in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `Insurance Premium Amount × Insurance Exchange Rate`.],
    [#strong[Other Costs / Additions (Foreign Currency)]], [Number], [Decimal `(15,2)`], [Must be `>= 0.00`. If `> 0`, currency code is mandatory.],
    [#strong[Other Costs Currency Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Valid ISO 4217 code; required when Other Costs Amount `> 0`.],
    [#strong[Other Costs Exchange Rate]], [Number], [Decimal `(12,4)`], [System-populated from GDCE exchange rate table.],
    [#strong[Other Costs in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `Other Costs / Additions × Other Costs Exchange Rate`.],
    [#strong[Deductions Amount (Foreign Currency)]], [Number], [Decimal `(15,2)`], [Must be `>= 0.00` and `< Total Invoice Amount`. If `> 0`, currency code is mandatory.],
    [#strong[Deductions Currency Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Valid ISO 4217 code; required when Deductions Amount `> 0`.],
    [#strong[Deductions Exchange Rate]], [Number], [Decimal `(12,4)`], [System-populated from GDCE exchange rate table.],
    [#strong[Deductions Amount in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `Deductions Amount × Deductions Exchange Rate`.],
    [#strong[Total Consignment Gross Mass (kg)]], [Number], [Decimal `(15,3)`], [Must be `> 0` and equal to the sum of Box 35 across all items.],
    [#strong[Incoterms Code]], [Text], [3 uppercase letters (`[A-Z]{3}`)], [Synchronized from Box 20; must be a valid ICC Incoterms® code.],
    [#strong[Named Place of Delivery]], [Text], [Up to 35 characters], [Synchronized from Box 20.],
    [#strong[Total Added Costs in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated net sum of additions less deductions in KHR.],
    [#strong[Total CIF Customs Value in KHR]], [Number], [Integer / Decimal `(18,0)`], [System-calculated: `Total Invoice Amount in KHR + Total Added Costs in KHR`.],
  )]
  , kind: table
  )

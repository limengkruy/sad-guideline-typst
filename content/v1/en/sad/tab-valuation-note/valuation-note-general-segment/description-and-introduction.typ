The #strong[SAD - Valuation Note - General Segment] represents the header-level financial and cost-apportionment workspace of the Customs Valuation Note in ASYCUDAWorld. While the main SAD header captures the total commercial invoice amount (Box 22), exchange rate (Box 23), and Incoterms delivery terms (Box 20), the Valuation Note General Segment aggregates all consignment-wide valuation adjustments---including external freight, internal freight, marine/cargo insurance, other dutiable additions, and allowable deductions---and converts them into Cambodia's national monetary unit (#strong[Khmer Riel - KHR]) to establish the total #strong[CIF (Cost, Insurance, and Freight)] customs value across the entire declaration.

Under Cambodia's #strong[Law on Customs (2007)] and #strong[Prakas No. 387 MEF on Customs Valuation], the customs value of imported goods is determined primarily using the #strong[Transaction Value Method (WTO Valuation Method 1)] on a #strong[CIF] basis at the first point of entry into the customs territory of the Kingdom of Cambodia. When a consignment comprises multiple goods items (`Box 31` / `Box 33`), the General Segment uses the declared #strong[Calculation Working Mode] to automatically prorate header-level transport, insurance, and incidental costs across each individual item by value or by gross weight.

#divider()

== Core Sub-Elements
=== Calculation Working Mode
Specifies the apportionment rule (`0`, `1`, or `2`) used by ASYCUDAWorld to distribute consignment-wide freight, insurance, other costs, and deductions across individual declaration items.

=== Total Invoice Amount (Foreign Currency)
The aggregate commercial invoice price for all goods covered by the declaration, expressed in the original foreign currency of the commercial transaction (linked to Box 22).

=== Invoice Currency Code
The three-letter ISO 4217 currency code (`USD`, `EUR`, `CNY`, `THB`, `JPY`, etc.) in which the commercial invoice is billed (linked to Box 22).

=== Invoice Exchange Rate
The official customs exchange rate published by the General Department of Customs and Excise (GDCE) / National Bank of Cambodia (NBC) in force on the date of registration of the declaration, used to convert the invoice currency into Khmer Riel (KHR) (linked to Box 23).

=== Total Invoice Amount in KHR
The system-calculated equivalent of the total commercial invoice amount in national currency (`Total Invoice Amount (Foreign Currency) × Invoice Exchange Rate`).

=== External Freight Amount (Foreign Currency)
The total cost of international transport (ocean freight, air freight, or cross-border land/rail haulage) incurred to bring the consignment from the foreign place of loading to the Cambodian border or port of entry, stated in the billing currency of the freight statement or Bill of Lading.

=== External Freight Currency Code
The three-letter ISO 4217 currency code for the declared external freight charges (typically `USD`).

=== External Freight Exchange Rate
The official GDCE exchange rate converting the external freight currency into Khmer Riel (KHR).

=== External Freight Amount in KHR
The system-calculated equivalent of the external freight charges in Khmer Riel (`External Freight Amount (Foreign Currency) × External Freight Exchange Rate`).

=== Internal Freight Amount (Foreign Currency)
Any inland transport or domestic haulage cost incurred within the customs territory or designated transit corridor that is legally includable in the customs value or separately declared for apportionment, expressed in foreign currency.

=== Internal Freight Currency Code
The three-letter ISO 4217 currency code for the declared internal freight charges.

=== Internal Freight Exchange Rate
The official GDCE exchange rate converting the internal freight currency into Khmer Riel (KHR).

=== Internal Freight Amount in KHR
The system-calculated equivalent of the internal freight charges in Khmer Riel (`Internal Freight Amount (Foreign Currency) × Internal Freight Exchange Rate`).

=== Insurance Premium Amount (Foreign Currency)
The total cargo insurance premium covering the transit of the goods up to the Cambodian port or place of importation, expressed in foreign currency as shown on the marine/air/transit insurance policy or calculated under GDCE statutory fallback rules.

=== Insurance Currency Code
The three-letter ISO 4217 currency code for the declared cargo insurance premium.

=== Insurance Exchange Rate
The official GDCE exchange rate converting the insurance currency into Khmer Riel (KHR).

=== Insurance Amount in KHR
The system-calculated equivalent of the cargo insurance premium in Khmer Riel (`Insurance Premium Amount (Foreign Currency) × Insurance Exchange Rate`).

=== Other Costs / Additions (Foreign Currency)
Any additional dutiable elements under Article 8 of the WTO Valuation Agreement and Prakas No. 387 MEF not already included in the invoice price---such as packing costs, selling commissions and brokerage, assists (dies, moulds, materials supplied free or at reduced cost), royalties and license fees, or origin terminal handling charges (`THC` / `EXW` pick-up charges)---expressed in foreign currency.

=== Other Costs Currency Code
The three-letter ISO 4217 currency code for the declared other costs / additions.

=== Other Costs Exchange Rate
The official GDCE exchange rate converting the other costs currency into Khmer Riel (KHR).

=== Other Costs in KHR
The system-calculated equivalent of the other costs / additions in Khmer Riel (`Other Costs / Additions (Foreign Currency) × Other Costs Exchange Rate`).

=== Deductions Amount (Foreign Currency)
Permissible post-importation or non-dutiable deductions that were included in the commercial invoice price (for example, post-importation inland transport inside Cambodia under `DDP`/`DAP` contracts, post-importation technical erection/installation charges, or allowable quantity/trade discounts separately substantiated), expressed in foreign currency.

=== Deductions Currency Code
The three-letter ISO 4217 currency code for the declared deduction amount.

=== Deductions Exchange Rate
The official GDCE exchange rate converting the deduction currency into Khmer Riel (KHR).

=== Deductions Amount in KHR
The system-calculated equivalent of the allowable deductions in Khmer Riel (`Deductions Amount (Foreign Currency) × Deductions Exchange Rate`).

=== Total Consignment Gross Mass (kg)
The aggregate gross weight in kilograms (`kg`) of all goods items covered by the declaration (equal to the sum of Box 35 across all items), used as the denominator when freight or other costs are apportioned by weight.

=== Incoterms Code
The three-letter ICC Incoterms® delivery code (`FOB`, `CFR`, `CIF`, `EXW`, `FCA`, `CPT`, `CIP`, `DAP`, `DDP`, etc.) synchronized from Box 20 of the main SAD header.

=== Named Place of Delivery
The geographical port, airport, or city associated with the declared Incoterms code (for example, `SHANGHAI PORT`, `LAEM CHABANG`, `SIHANOUKVILLE PORT`), synchronized from Box 20 of the main SAD header.

=== Total Added Costs in KHR
The net sum in Khmer Riel (KHR) of all valuation adjustments added to (or deducted from) the commercial invoice base across the consignment (`External Freight + Internal Freight + Insurance + Other Costs − Deductions`, depending on the applicable Incoterms rule).

=== Total CIF Customs Value in KHR
The final aggregate customs value of the entire consignment in Khmer Riel (`Total Invoice Amount in KHR + Total Added Costs in KHR`), which equals the sum of all item-level CIF customs values (`Box 46` / Valuation Note Item Segment).

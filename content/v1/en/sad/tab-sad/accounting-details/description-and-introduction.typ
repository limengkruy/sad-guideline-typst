== Purpose and Scope
#strong[Box B (Accounting Details)] on the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system serves as the #strong[declaration-level revenue accounting, tax assessment (`A-Number`), customs guarantee, and official payment receipt (`R-Number`) control block], in accordance with #strong[Prakas No. 1447 MEF.BK], #strong[Articles 35--42 of the Law on Customs (2007)], and #strong[Prakas No. 452 MEF.BK] on Customs Processing Fees.

Whereas #strong[Box 47 (Calculation of Taxes)] computes itemized duties and taxes (`COP`, `SOP`, `VOP`, etc.) for each individual commodity line, #strong[Box B] aggregates all item-level taxes across the entire SAD (including continuation sheets), adds declaration-level #strong[Global Taxes and Fees] (such as the Customs Processing Fee `CPF` and container scanning fees), records any customs bank guarantee or security for suspense/transit regimes, and stamps the official #strong[Assessment Number (`A-Number`)] and #strong[Customs Receipt Number (`R-Number`)] once duties, taxes, and fees are paid via GDCE e-Payment or cash.

#divider()

== Overview of the 13 Sub-Fields
=== Manual Adjusted Tax Amount (KHR)
- #strong[Data Type]: Numeric (`number`, in Khmer Riel `KHR`)
- #strong[Function]: Records a manually adjusted duty or tax amount in `KHR` only when authorized by a specific customs regime or administrative assessment ruling (normally `0`).

=== Mode of Payment
- #strong[Data Type]: Text (`text`, e.g., `"E-PAYMENT"`, `"CASH"`, `"BANK GUARANTEE"`)
- #strong[Function]: Displays the primary payment settlement method for the declaration's payable duties, taxes, and fees.

=== Assessment Serial
- #strong[Data Type]: 1-letter uppercase character (`text`, standard value `"A"`)
- #strong[Function]: System-generated serial prefix identifying the official customs tax assessment sequence.

=== Assessment Number
- #strong[Data Type]: Sequential positive integer (`number`)
- #strong[Function]: System-generated official customs Assessment Number assigned when the SAD passes documentary/physical verification and is formally assessed (`Assessed`).

=== Post Entry Amendment Number
- #strong[Data Type]: Integer (`number`, `0` for original assessment; `1`, `2`, etc. for post-entry amendments)
- #strong[Function]: Tracks sequential post-clearance / post-entry amendments made to an already assessed SAD.

=== Assessment Date
- #strong[Data Type]: Date string (`text`, format `DD/MM/YYYY`)
- #strong[Function]: System-generated date on which the SAD tax assessment (`A-Number`) was officially issued.

=== Receipt Serial
- #strong[Data Type]: 1-letter uppercase character (`text`, standard value `"R"`)
- #strong[Function]: System-generated serial prefix identifying the official customs payment receipt sequence.

=== Customs Receipt Number
- #strong[Data Type]: Sequential positive integer (`number`)
- #strong[Function]: System-generated official Customs Receipt Number issued upon verified settlement of all payable duties, taxes, and fees.

=== Receipt Date
- #strong[Data Type]: Date string (`text`, format `DD/MM/YYYY`)
- #strong[Function]: System-generated date on which the official customs receipt (`R-Number`) was issued.

=== Guarantee Amount (KHR)
- #strong[Data Type]: Numeric (`number`, in Khmer Riel `KHR`)
- #strong[Function]: Records the total monetary security / customs guarantee amount in `KHR` required to cover suspended duties and taxes under warehousing (`7100`), temporary admission (`5300`), inward processing (`5100`), or transit (`8000`) regimes.

=== Guarantee Date
- #strong[Data Type]: Date string (`text`, format `DD/MM/YYYY`)
- #strong[Function]: Records the issuance or validity date of the customs bank guarantee or security instrument.

=== Global Declaration Taxes & Fees (KHR)
- #strong[Data Type]: Numeric (`number`, in Khmer Riel `KHR`)
- #strong[Function]: System-calculated sum of declaration-level global fees and administrative charges (such as the Customs Processing Fee `CPF` and X-ray scanning fee under #strong[Prakas No. 452 MEF.BK]).

=== Total Declaration Duties & Taxes Payable (KHR)
- #strong[Data Type]: Numeric (`number`, in Khmer Riel `KHR`)
- #strong[Function]: System-calculated grand total of all item-level payable duties and taxes (from #strong[Box 47] across all items) plus #strong[Global Declaration Taxes & Fees (KHR)], representing the exact total amount payable in Khmer Riel on the #strong[Assessment Notice].

== Purpose and Scope
#strong[Box 54 (Place and Date / Declarant Signature)] on the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system is the #strong[final mandatory legal attestation, electronic authentication, and declarant signatory block] on every customs declaration (`IM`, `EX`, and `TR`), in accordance with #strong[Articles 29--33 and 73--75 of the Law on Customs (2007)], #strong[Prakas No. 1447 MEF.BK], and #strong[Prakas No. 788 MEF] on Customs Brokers.

Under Cambodian customs law, lodging and registering a SAD in #strong[ASYCUDA World] constitutes a binding legal declaration to the General Department of Customs and Excise (`GDCE`). By completing #strong[Box 54] under their authenticated personal `Declarant ASYCUDA Username` (and signing/stamping the printed SAD where required), the #strong[Authorized Declarant or Licensed Customs Broker Signatory] formally certifies that:

+ All particulars declared across the General Segment, Item Segment, Valuation Note, and Auxiliary Tabs are #strong[true, complete, and accurate]\;
+ All attached and scanned supporting commercial invoices, packing lists, transport documents, certificates of origin, and regulatory permits (#strong[Box 44 / Attached Document / Scanned Document]) are #strong[authentic and unaltered]\; and
+ The declarant and the importer/exporter accept full joint and several legal and financial responsibility for any inaccuracies, omissions, or customs offenses.

#divider()

== Overview of the 4 Sub-Fields
=== Place and Date of Declaration
- #strong[Data Type]: Text / Date string (`text`, e.g., `"PHNOM PENH, 22/10/2026"` or `"22/10/2026"`)
- #strong[Function]: Records the geographical place and official date on which the declarant completes and submits the SAD for registration.

=== Authorized Declarant / Broker Signatory Name
- #strong[Data Type]: Text (`text`)
- #strong[Function]: Records the full legal name (and broker card/license reference where applicable) of the accredited natural person signing and submitting the SAD on behalf of the Declarant entity named in #strong[Box 14].

=== Declarant Telephone Number
- #strong[Data Type]: Text (`text`)
- #strong[Function]: Records the active direct mobile or office telephone number of the signatory declarant/broker so customs officers can contact them immediately regarding documentary queries, selectivity notifications, or physical inspection scheduling.

=== Declarant ASYCUDA Username
- #strong[Data Type]: Alphanumeric string (`text`)
- #strong[Function]: System-populated personal #strong[ASYCUDA World User Account ID] of the logged-in declarant/broker who created, validated, and registered the SAD, forming an immutable electronic audit trail.

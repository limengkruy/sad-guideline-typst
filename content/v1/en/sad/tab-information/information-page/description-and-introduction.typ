== Overview and Purpose
The #strong[SAD - Information Page] (`ទំព័រព័ត៌មានបន្ថែម`) is the primary section of the #strong[Information Tab] (`tab-information`) in the #strong[ASYCUDA World] system of the General Department of Customs and Excise of Cambodia (GDCE). It provides a consolidated declaration identification header alongside a dedicated free-text operational notepad (`Declaration Remarks & Instructions`) where customs brokers, declarants, and customs officers can record declaration-wide explanatory notes, technical specifications, exemption justification narratives, post-clearance amendment reasons, or special inspection instructions that exceed the space available on the main SAD form (`tab-sad`).

While #strong[Box 44 (`Item Remarks / Free Text`)] on the main SAD form captures notes specific to an individual commodity item line, the #strong[SAD - Information Page] captures #strong[declaration-level remarks] that apply to the entire consignment as a whole.

== Structure of the SAD - Information Page
The #strong[SAD - Information Page] is organized into two functional groups containing 19 data elements:

=== 1. Declaration Identification & Registration Header (18 Sub-Fields)
These fields mirror and synchronize with the core registration, assessment, and declarant identification data from #strong[Box A], #strong[Box 1], #strong[Box 5], #strong[Box 7], #strong[Box 14], and #strong[Box B] of the main SAD form:

=== Customs Office Code
The 5-character GDCE code of the customs office of lodgement (e.g., `KHSHV`, `KHPNH`, `KHBVT`).

=== Customs Office Name
The official name of the customs office of lodgement, auto-populated from #strong[Customs Office Code].

=== Model of Declaration
The 2-letter declaration model code from Box 1 (e.g., `IM` for Import, `EX` for Export).

=== General Regime
The 1-digit general customs procedure code from Box 1 (e.g., `4` for home consumption, `1` for outright export, `7` for warehousing, `8` for transit).

=== Registration Year
The 4-digit calendar year in which the SAD is registered (`YYYY`, e.g., `2025`).

=== Registration Serial
The system-generated registration series letter (typically `"C"` or `"I"` / `"E"` depending on office series).

=== Registration Number
The sequential official registration number assigned by ASYCUDA World upon registration.

=== Registration Date
The official date of registration (`DD/MM/YYYY`).

=== Declarant Reference Year
The 4-digit year of the declarant's commercial file reference from Box 7 (`YYYY`).

=== Declarant Reference Number
The declarant's internal commercial job or file tracking reference number from Box 7.

=== Assessment Year
The 4-digit year in which customs duties and taxes were assessed (`YYYY`).

=== Assessment Serial
The system-generated assessment series letter from Box B (typically `"A"`).

=== Assessment Number
The sequential official customs assessment number assigned upon liquidation.

=== Post Entry Amendment Number
The post-clearance amendment sequence number (`0` for original assessment, `1`, `2`, etc. for subsequent post-entry amendments).

=== Assessment Date
The official date of customs duty assessment (`DD/MM/YYYY`).

=== Number of Items
The total count of commodity item lines declared on the SAD (synchronized with Box 5).

=== Declarant Code
The GDCE license/registration code of the customs broker or declarant from Box 14.

=== Declarant Name
The registered name of the customs broker or declarant company, auto-populated from #strong[Declarant Code].

#divider()

=== 2. Free-Text Operational Notepad (1 Sub-Field)
=== Declaration Remarks & Instructions
A multi-line free-text field (`comment`) where the declarant or customs officer enters declaration-wide remarks, ministerial exemption decree references, split-shipment explanations, joint inspection requests, or post-entry amendment justifications.

== Overview
The #strong[SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)] section in the #strong[CVDS Tab (`tab-cvds`)] of ASYCUDA World integrates the Single Administrative Document (SAD) with the General Department of Customs and Excise (GDCE) #strong[Customs Valuation Database System (`CVDS`)]. Under #strong[Prakas No. 387 MEF on Customs Valuation] and #strong[Articles 1--8 of the WTO Customs Valuation Agreement], the CVDS module records official customs valuation rulings, pre-arrival valuation approvals, benchmark price risk verifications, and commercial transaction evidence supporting the customs value declared in #strong[SAD Box 43 (`Valuation Method`)], #strong[Box 42 (`Item Price`)], and #strong[Box 46 (`Statistical / Customs Value`)].

== Core Operational and Valuation Control Functions
+ #strong[Linking Pre-Arrival or Clearance-Stage Valuation Approvals (`CVDS Rulings`):] Connects a customs declaration to an approved #strong[CVDS Valuation Approval Ruling Number] issued by the GDCE Department of Planning, Technique and International Affairs (or the Customs Valuation Unit) for sensitive, high-risk, or advance-ruling commodities (e.g., motor vehicles, electronics, beverages, construction materials, or related-party transactions).
+ #strong[Automated Price Risk Benchmarking:] Enables ASYCUDA World's selectivity and valuation engine to compare the declared Transaction Value (#strong[WTO Method 1]) against historical cleared transaction values and reference price ranges stored in the national CVDS database for identical (#strong[Method 2]) or similar (#strong[Method 3]) goods.
+ #strong[Centralized Repository of Valuation Evidence:] Captures the structured list of commercial contracts, manufacturer price lists, international bank remittance slips (`T/T` or `L/C`), royalty agreements, and advance rulings in the #strong[CVDS Supporting Documents Grid].

#divider()

== Sub-Fields and Placeholders Covered in This Section
=== 1. Valuation Office, Ruling & Linked Declaration Identification
- #strong[Customs Office Code] & #strong[Customs Office Name]: Identifies the customs office where the CVDS valuation record or SAD was lodged.
- #strong[Declaration Model Code]: Indicates the declaration regime model (`IM` for Import, `EX` for Export).
- #strong[CVDS Valuation Approval Ruling Number] & #strong[Valuation Ruling Approval Date]: The official reference number and issuance date (`DD/MM/YYYY`) of the GDCE CVDS valuation approval certificate, advance ruling on valuation, or price verification sheet.
- #strong[Linked Customs Declaration Number] & #strong[Linked Declaration Registration Date]: The official `C-Number` and registration date (`DD/MM/YYYY`) of the SAD linked to this CVDS valuation record.
- #strong[Customs Clearance Office Code] & #strong[Customs Clearance Office Name]: The customs office where physical cargo clearance and duty assessment take place.

=== 2. Importer, Exporter & Supporting Valuation Evidence
- #strong[Importer Code (TIN)] & #strong[Importer Name]: Taxpayer Identification Number (TIN) and legal name of the Cambodian importer (matching SAD Box 8).
- #strong[Exporter Code (TIN)] & #strong[Exporter Name]: Identification code (if applicable) and legal name of the foreign supplier/exporter (matching SAD Box 2).
- #strong[CVDS Supporting Documents Grid]: Structured grid listing all valuation evidence documents, reference prices, commercial sales contracts, payment transfers, and valuation rulings substantiating the declared customs value.

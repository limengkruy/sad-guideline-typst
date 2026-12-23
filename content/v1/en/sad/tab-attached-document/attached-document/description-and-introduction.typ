The #strong[SAD - Attached Document] tab is the official supporting document register and license/quota write-off ledger in ASYCUDAWorld, directly linked to #strong[Box 44 (Additional Information / Documents Produced / Certificates and Authorizations)] of the Single Administrative Document (SAD).

Under #strong[Article 29 of the Law on Customs (2007)] and #strong[Prakas No. 107 MEF on the Management of Customs Declarations], every customs declaration lodged with the General Department of Customs and Excise (GDCE) must be accompanied by the commercial, transport, origin, and regulatory documents required for customs valuation, tariff classification, preferential duty treatment, and non-tariff measure (NTM) compliance. The #strong[SAD - Attached Document] tab performs two critical functions in ASYCUDAWorld:

+ #strong[Supporting Document Registration:] Records the document type code, official reference number, and issuance date of every supporting document---either at the declaration header level (`Associated Item Number = 0`) or linked to a specific goods item (`Associated Item Number = 1, 2, ...`).
+ #strong[Automated License / Quota Write-Off (Cambodia National Single Window - NSW Integration):] When an import/export permit, Sanitary/Phytosanitary (SPS) certificate, or Qualified Investment Project (QIP) Council for the Development of Cambodia (CDC) Master List is attached to a specific item, this tab records the #strong[License / Permit Line Item Number], #strong[License Item Description], #strong[License Written-Off Value Amount], and #strong[License Deduction Unit of Measurement] to automatically deduct the imported quantity or value from the approved e-Permit balance.

#divider()

== Core Sub-Elements
=== Customs Office Code and Customs Office Name
The five-character UN/LOCODE customs office code (`KHPNH`, `KHKOS`, `KHPOP`, `KHMBA`, etc.) and official office name of the office of lodgement, synchronized from #strong[Box A].

=== Model of Declaration and General Regime
The declaration regime model (`IM`, `EX`, etc.) and single-digit general customs procedure code (`4` for Home Use, `1` for Outright Export, `7` for Customs Warehousing, etc.), synchronized from #strong[Box 1].

=== Registration Year, Registration Serial, Registration Number, and Registration Date
The system-generated official registration identifier (`Registration Year`, `Registration Serial` such as `C`, `Registration Number`, and `Registration Date` in `DD/MM/YYYY`) assigned by ASYCUDAWorld upon declaration registration.

=== Declarant Reference Year and Declarant Reference Number
The declarant's internal commercial file year (`YYYY`) and tracking reference number synchronized from #strong[Box 7].

=== Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, and Assessment Date
The system-generated customs duty assessment identifier (`Assessment Year`, `Assessment Serial` such as `A`, `Assessment Number`, `Post Entry Amendment Number`, and `Assessment Date` in `DD/MM/YYYY`) populated when the declaration is assessed.

=== Number of Items
The system-calculated total count of goods items declared on the SAD (synchronized with #strong[Box 5]).

=== Declarant Code and Declarant Name
The customs broker / declarant identification code and registered entity name synchronized from #strong[Box 14].

=== Associated Item Number
Indicates which declaration item the supporting document applies to:

- Enter `0` for #strong[declaration-wide documents] that cover the entire consignment (for example, the master Commercial Invoice, Packing List, or Bill of Lading when applicable to all items).
- Enter `1`, `2`, `3`, etc. for #strong[item-specific documents] prompted by the HS/AHTN commodity code in #strong[Box 33], the preferential tariff indicator in #strong[Box 36], or the Extended Procedure Code (`CPC`) in #strong[Box 37] (such as an ASEAN Form D Certificate of Origin, a QIP Master List item, or a Ministry of Health / MAFF import permit).

=== Attached Document Code and Attached Document Type Name
The standard GDCE / ASYCUDAWorld attached document type code (e.g., `001` for Commercial Invoice, `002` for Packing List, `705` for Bill of Lading, `861` for Certificate of Origin Form D, `851` for Import Permit / QIP Master List) and its auto-populated official description.

=== Attached Document Reference Number and Attached Document Issue Date
The unique reference number printed on the supporting document (invoice number, B/L number, Certificate of Origin reference, or NSW e-Permit number) and its date of issuance (`DD/MM/YYYY`).

=== License / Permit Line Item Number and License Item Description
When the attached document is a quota-controlled import permit, QIP CDC Master List, or NSW e-Permit, these fields identify the exact line item number on the permit and its approved commodity description.

=== License Written-Off Value Amount and License Deduction Unit of Measurement
The numerical quantity or monetary value deducted ("written off") from the remaining balance of the attached permit/license for this declaration item, together with the applicable unit of measurement (`KGM`, `NMB`, `LTR`, `USD`, etc.).

=== Attached Supporting Documents List
The interactive summary table displaying all supporting documents and license write-off entries registered on the declaration.

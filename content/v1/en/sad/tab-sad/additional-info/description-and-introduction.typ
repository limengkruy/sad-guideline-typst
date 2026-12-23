== Purpose and Scope
#strong[Box 44 (Additional Info / Documents Produced / Certificates)] on the item segment of the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system serves as the #strong[central regulatory compliance, permit write-off, and documentary linkage hub] for each declared commodity line item, in accordance with #strong[Prakas No. 1447 MEF.BK], #strong[Sub-Decree No. 370 ANKr.BK] (List of Prohibited and Restricted Goods), and Cambodia National Single Window (`CNSW`) integration rules.

Through its 9 structured sub-fields, #strong[Box 44] connects the specific SAD item line to:

- #strong[Electronic Licenses, Permits, Certificates, and Others (LPCO)] issued by Other Government Agencies (OGAs) via the Cambodia National Single Window (`CNSW`) and #strong[Qualified Investment Project (QIP) Master Lists] approved by the Council for the Development of Cambodia (CDC) and the General Department of Customs and Excise (GDCE), including real-time value and quantity quota write-offs;
- #strong[Attached Commercial and Regulatory Documents] (Commercial Invoices, Packing Lists, Certificates of Origin Form D/E/RCEP/CCFTA/CKFTA, Sanitary & Phytosanitary `SPS` certificates, and MEF/GDCE duty relief authorizations) summarized in the #strong[Attached Document] tab;
- #strong[Prior Administrative / Customs Document References] and secondary bonded warehouse tracking; and
- #strong[Item-Specific Technical or Exemption Remarks] entered as free text to assist customs verification officers.

#divider()

== Overview of the 9 Sub-Fields
=== License / Permit Reference Number
- #strong[Data Type]: Alphanumeric string (`text`)
- #strong[Function]: Records the official authorization number of an import/export permit, restricted goods license (Sub-Decree 370), or CDC/GDCE QIP Master List registered in ASYCUDA World / CNSW for automated quota deduction.

=== Deducted Value from License
- #strong[Data Type]: Numeric / decimal (`number`)
- #strong[Function]: Specifies the monetary value amount (in the currency of the license/Master List) to be written off from the remaining authorized value balance of the referenced license/permit for this item line.

=== Deducted Quantity from License
- #strong[Data Type]: Numeric / decimal (`number`)
- #strong[Function]: Specifies the physical quantity (in the unit of measure governed by the license/Master List) to be written off from the remaining authorized quantity quota of the referenced license/permit for this item line.

=== Value Detail Item Code
- #strong[Data Type]: Alphanumeric code (`text`)
- #strong[Function]: Records a specialized valuation calculation or item pricing rule sub-code when required by GDCE valuation directives (normally left blank `""`).

=== Attached Document Code
- #strong[Data Type]: Alphanumeric code (`text`, e.g., `001`, `002`, `003`, `851`, `861`, `911`)
- #strong[Function]: Identifies the primary attached supporting document codes linked to this item line in the #strong[Attached Document] tab.

=== Previous Document Reference
- #strong[Data Type]: Alphanumeric string (`text`)
- #strong[Function]: Records a supplementary previous customs declaration number, administrative release order, or prior authorization reference linked to the item line.

=== Additional Warehouse Code
- #strong[Data Type]: Alphanumeric code (`text`)
- #strong[Function]: Identifies a secondary or transfer customs bonded warehouse code when goods move between bonded facilities or require secondary warehouse tracking alongside #strong[Box 49].

=== Reserved Regulatory Field
- #strong[Data Type]: Alphanumeric string (`text`)
- #strong[Function]: Reserved regulatory tracking field populated only when instructed by specific GDCE technical notices or ministerial Prakas.

=== Item Remarks / Free Text
- #strong[Data Type]: Free-text string (`text`)
- #strong[Function]: Allows the declarant to enter detailed item-level explanatory notes, exemption legal citations, serial/chassis summaries, or technical clarifications for customs officers.

ASYCUDA World performs cross-field and cross-tab validation between the #strong[SAD - CVDS (`ប្រព័ន្ធមូលដ្ឋានទិន្នន័យតម្លៃគយ (CVDS)`)] section, the #strong[Main SAD Tab (`tab-sad`)], the #strong[Valuation Note Tab (`tab-valuation-note`)], and the #strong[Attached Documents Tab (`tab-attached-document`)]:

#divider()

== 1. Cross-Tab Validation with Main SAD and Valuation Note
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Rule ID], [Cross-Checked Fields], [Validation Logic],),
    table.hline(),
    [#strong[CVDS-CF-01]], [#strong[Importer Code (TIN)] & #strong[Importer Name] vs. #strong[SAD Box 8 (`Consignee`)]], [The #strong[Importer Code (TIN)] and #strong[Importer Name] in the CVDS tab must match #strong[SAD Box 8] AND must match the beneficiary TIN recorded on the #strong[CVDS Valuation Approval Ruling Number]. A CVDS ruling issued to one importer cannot be used by a different importer TIN.],
    [#strong[CVDS-CF-02]], [#strong[Exporter Name] vs. #strong[SAD Box 2 (`Exporter / Consignor`)]], [The foreign supplier/exporter name in #strong[Exporter Name] must correspond to the consignor declared in #strong[SAD Box 2] and on the Commercial Invoice.],
    [#strong[CVDS-CF-03]], [#strong[CVDS Valuation Approval Ruling Number] vs. #strong[SAD Box 44 (`Additional Information / Documents`)] & #strong[Attached Documents Tab]], [Whenever a #strong[CVDS Valuation Approval Ruling Number] is declared in the CVDS tab, the corresponding ruling/approval reference should also be declared in the #strong[Attached Documents Tab (`tab-attached-document`)] / #strong[SAD Box 44], and the declared #strong[Item Price (Box 42)] and #strong[Valuation Method (Box 43)] must conform to the approved CVDS valuation ruling.],
    [#strong[CVDS-CF-04]], [#strong[CVDS Supporting Documents Grid] vs. #strong[SAD Box 43 (`Valuation Method`)]], [\- If #strong[SAD Box 43] is `1` (WTO Method 1 --- Transaction Value), the #strong[CVDS Supporting Documents Grid] should contain commercial transaction evidence (Commercial Invoice, Sales Contract, Bank Remittance `T/T` or `L/C`, or Advance Valuation Ruling). #linebreak()- If #strong[SAD Box 43] is `2`, `3`, or `6` (following a CVDS valuation uplift/adjustment), the grid must reference the official #strong[CVDS Valuation Decision / Benchmark Record] used to determine the customs value in #strong[Box 45 (`Adjustment`)] or #strong[Box 46 (`Statistical Value`)].],
    [#strong[CVDS-CF-05]], [#strong[Customs Office Code] & #strong[Linked Customs Declaration Number] vs. #strong[SAD Box A]], [#strong[Customs Office Code], #strong[Linked Customs Declaration Number], and #strong[Linked Declaration Registration Date] must match the official registration details in #strong[SAD Box A].],
  )]
  , kind: table
  )

== Step-by-Step Filling Method
=== 1. Verifying the 18 Synchronized Header Fields
- #strong[Customs Office Code] & #strong[Customs Office Name]: Verify that the 5-character GDCE office code (e.g., `KHSHV`) and office title match #strong[Box A] on `tab-sad`.
- #strong[Model of Declaration] & #strong[General Regime]: Verify that the model (`IM` or `EX`) and 1-digit regime (`4`, `1`, `5`, `7`, `8`) match #strong[Box 1].
- #strong[Registration Year], #strong[Registration Serial], #strong[Registration Number], & #strong[Registration Date]: Populated automatically by ASYCUDA World upon registration (e.g., `2025`, `"C"`, `64210`, `"15/10/2025"`).
- #strong[Declarant Reference Year] & #strong[Declarant Reference Number]: Verify that the year (`2025`) and internal broker job number (e.g., `"IMP-2025-00845"`) match #strong[Box 7].
- #strong[Assessment Year], #strong[Assessment Serial], #strong[Assessment Number], #strong[Post Entry Amendment Number], & #strong[Assessment Date]: Populated automatically by ASYCUDA World upon assessment (e.g., `2025`, `"A"`, `45812`, `0`, `"15/10/2025"`).
- #strong[Number of Items]: Displays the total integer count of commodity items declared in #strong[Box 5] (e.g., `3`).
- #strong[Declarant Code] & #strong[Declarant Name]: Displays the customs broker/declarant code and registered company name from #strong[Box 14].

=== 2. Completing `Declaration Remarks & Instructions`
+ Navigate to the #strong[Information Tab] (`tab-information`) -\> #strong[SAD - Information Page].
+ Click inside the #strong[Declaration Remarks & Instructions] text box.
+ Enter clear, structured, professional remarks in Khmer or English describing any declaration-level regulatory approvals, special handling requests, or operational explanations:
  - Cite official document numbers, dates, and issuing authorities (e.g., `GDCE AUTHORIZATION NO. 4120 GDCE DATED 10/10/2025 FOR QIP EXEMPTION UNDER MASTER LIST ML-2025-CDC-00841`).
  - Avoid vague or informal notes.

== Technical Validation Specifications
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Field Title (EN)], [Field Title (KH)], [Data Type], [Validation & Format],),
    table.hline(),
    [`Customs Office Code`], [`កូដការិយាល័យគយ`], [`text`], [5-character GDCE office code (`KHxxx`).],
    [`Customs Office Name`], [`ឈ្មោះការិយាល័យគយ`], [`text`], [Auto-populated official office name.],
    [`Model of Declaration`], [`គំរូប្រតិវេទន៍`], [`text`], [2-character regime model (`IM`, `EX`).],
    [`General Regime`], [`របបគយទូទៅ`], [`text`], [1-digit general regime code (`1`--`9`).],
    [`Registration Year`], [`ឆ្នាំចុះបញ្ជី`], [`number`], [4-digit year (`YYYY`).],
    [`Registration Serial`], [`អក្សរសម្គាល់ការចុះបញ្ជី`], [`text`], [1-character serial letter (`"C"`, `"I"`, `"E"`).],
    [`Registration Number`], [`លេខចុះបញ្ជី`], [`number`], [Positive integer assigned by system.],
    [`Registration Date`], [`កាលបរិច្ឆេទចុះបញ្ជី`], [`text`], [Date in `DD/MM/YYYY` format.],
    [`Declarant Reference Year`], [`ឆ្នាំនៃលេខយោងប្រតិវេទករ`], [`number`], [4-digit year (`YYYY`).],
    [`Declarant Reference Number`], [`លេខយោងប្រតិវេទករ`], [`text`], [Alphanumeric broker reference string.],
    [`Assessment Year`], [`ឆ្នាំកំណត់ពន្ធ`], [`number`], [4-digit year (`YYYY`).],
    [`Assessment Serial`], [`អក្សរសម្គាល់ការកំណត់ពន្ធ`], [`text`], [1-character serial letter (`"A"`).],
    [`Assessment Number`], [`លេខកំណត់ពន្ធ`], [`number`], [Positive integer assigned upon liquidation.],
    [`Post Entry Amendment Number`], [`លេខកែតម្រូវក្រោយការបញ្ចេញទំនិញ (Post-Entry)`], [`number`], [Non-negative integer (`0` for original, `>= 1` for post-entry amendment).],
    [`Assessment Date`], [`កាលបរិច្ឆេទកំណត់ពន្ធ`], [`text`], [Date in `DD/MM/YYYY` format.],
    [`Number of Items`], [`ចំនួនមុខទំនិញសរុប`], [`number`], [Positive integer matching total item count in Box 5.],
    [`Declarant Code`], [`កូដប្រតិវេទករ`], [`text`], [Registered GDCE broker/declarant code.],
    [`Declarant Name`], [`ឈ្មោះប្រតិវេទករ`], [`text`], [Auto-populated broker/declarant name.],
    [`Declaration Remarks & Instructions`], [`កំណត់សម្គាល់បន្ថែមនៃប្រតិវេទន៍`], [`text`], [Multi-line free-text string (up to system character limit) or `""`.],
  )]
  , kind: table
  )

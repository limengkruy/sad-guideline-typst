All header fields on the #strong[SAD - Information Page] are bound by strict cross-tab synchronization rules with the main SAD tab (`tab-sad`) and the #strong[Assessment Notice Tab] (`tab-assessment-notice`).

== Key Cross-Field Validation Matrix
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Information Page Field Title], [Synchronized SAD Box / Tab], [Cross-Field Validation Logic],),
    table.hline(),
    [`Customs Office Code` & `Customs Office Name`], [#strong[Box A --- Office of Lodgement] (`tab-sad`) & #strong[Assessment Notice] (`tab-assessment-notice`)], [Must be 100% identical across `tab-sad`, `tab-assessment-notice`, and `tab-information`.],
    [`Model of Declaration` & `General Regime`], [#strong[Box 1 --- Declaration] (`Declaration Type Code` & `Customs Regime Code`)], [`Model of Declaration` (`IM`/`EX`) and `General Regime` (`4`, `1`, `5`, `7`, `8`) must match Box 1 of the main SAD form.],
    [`Registration Year`, `Registration Serial`, `Registration Number`, & `Registration Date`], [#strong[Box A --- Office of Lodgement] (`Registration Number` & `Registration Date`)], [Synchronized with the official `C-Number` assigned in Box A upon registration.],
    [`Declarant Reference Year` & `Declarant Reference Number`], [#strong[Box 7 --- Reference Number] (`Commercial Reference Number`)], [Must match the year and internal reference number declared by the broker in Box 7.],
    [`Assessment Year`, `Assessment Serial`, `Assessment Number`, `Post Entry Amendment Number`, & `Assessment Date`], [#strong[Box B --- Accounting Details] (`tab-sad`) & #strong[Assessment Notice] (`tab-assessment-notice`)], [Synchronized with the official `A-Number` and post-entry amendment counter generated upon customs assessment.],
    [`Number of Items`], [#strong[Box 5 --- Items] (`Total Number of Items`)], [Must equal the exact count of commodity item lines (`Box 32`) on the SAD.],
    [`Declarant Code` & `Declarant Name`], [#strong[Box 14 --- Declarant / Representative]], [Must match the licensed customs broker or authorized declarant code and name in Box 14.],
    [`Declaration Remarks & Instructions`], [#strong[Box 44 (`Item Remarks / Free Text`)] & #strong[Attached Document Tab] (`tab-attached-document`)], [Any GDCE approval letters, QIP Master Lists, or ministerial exemption letters cited in `Declaration Remarks & Instructions` must also be formally listed and uploaded in `tab-attached-document` / `tab-scanned-document`.],
  )]
  , kind: table
  )

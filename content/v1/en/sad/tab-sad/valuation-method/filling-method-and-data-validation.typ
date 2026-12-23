== Step-by-Step Filling Guide
=== Valuation Method Code
+ #strong[Determine Whether a Bona Fide Sale for Export Exists]:
  - Check #strong[Box 24 (Nature of Transaction)] and the Commercial Invoice. If the import results from an outright commercial purchase (`11` in Box 24) supported by verifiable invoice and payment records, select `"1"` (Transaction Value of Imported Goods).
+ #strong[Select Alternative Method When No Sale Exists or Value Is Adjusted]:
  - If the shipment consists of free replacements, warranty parts, gifts, samples, donated goods, or leased equipment where no sale occurred, or if the value is established using Identical Goods (`"2"`), Similar Goods (`"3"`), Deductive Value (`"4"`), Computed Value (`"5"`), or the Fallback / CVDS Reference Method (`"6"`), select the corresponding code `"2"` through `"6"` from the dropdown list.
+ #strong[Leave Blank for Exports]:
  - On export declarations (`EX` in Box 1), leave `Valuation Method Code` empty (`""`) unless instructed otherwise.

#divider()

== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Validation Rule], [System Check in ASYCUDA World], [Error / Rejection Behavior],),
    table.hline(),
    [#strong[Allowed Code Values]], [If populated, `Valuation Method Code` must be a valid code in the GDCE WTO Valuation Method reference table (`"1"`, `"2"`, `"3"`, `"4"`, `"5"`, `"6"`).], [Hard error: `"Invalid Valuation Method Code"` if any unrecognized character or number (e.g., `"0"` or `"7"`) is entered.],
    [#strong[Alignment with CVDS Tab]], [When an item's declared unit value is adjusted upward to match a GDCE Customs Valuation Database System (`CVDS`) benchmark or ruling during selectivity/assessment, the valuation method code and CVDS status must be consistent.], [Officer verification check in the #strong[CVDS] and #strong[Valuation Note] tabs.],
    [#strong[Consistency with Box 24 (Nature of Transaction)]], [Declaring Method `"1"` while #strong[Box 24] indicates a free-of-charge transfer, gift, or bailment/lease (where no sale exists) is logically inconsistent.], [Triggers documentary/valuation query during customs verification.],
  )]
  , kind: table
  )

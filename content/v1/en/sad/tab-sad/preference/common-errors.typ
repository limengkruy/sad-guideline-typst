#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([\#], [Common Error], [Why It Happens], [System / Audit Impact], [Correct Practice],),
    table.hline(),
    [#strong[1]], [#strong[Mismatch between Box 36 Agreement Code and Attached C/O Form Type]], [Entering `CCFTA` in Box 36 because it has a `0%` tariff rate while presenting an ASEAN-China #strong[Form E] (`ACFTA`) Certificate of Origin.], [Rejection of the preferential tariff claim during GDCE documentary verification, reassessment at MFN rate, and administrative penalty.], [Always enter the exact FTA code in Box 36 (`ACFTA` for Form E, `CCFTA` for Form CCFTA, `RCEP` for Form RCEP) that matches the C/O form actually issued.],
    [#strong[2]], [#strong[Entering Form Name Instead of Agreement Code]], [Typing `FORM D`, `FORM E`, or `FORME` in `Tariff Preference Code`.], [Immediate ASYCUDA World validation error (`Invalid Tariff Preference Code`).], [Always use the official agreement code (`ATIGA`, `ACFTA`, `AKFTA`, `RCEP`, etc.) from the dropdown list.],
    [#strong[3]], [#strong[Claiming Preference When Country of Origin (Box 34) Is Not a Party]], [Entering `ATIGA` in Box 36 when Box 34 (`country-code`) is `CN` or `TW` because the cargo was transshipped via Thailand (`TH` in Box 15).], [Hard cross-validation error between Box 34 and Box 36.], [Verify the true Country of Origin in Box 34; shipping from an ASEAN port does not confer `ATIGA` origin to non-ASEAN goods.],
    [#strong[4]], [#strong[Claiming Preference Without Third-Country Invoicing Endorsement]], [Claiming `ATIGA` or `ACFTA` when the Commercial Invoice is issued by a trader in Singapore, Hong Kong, or UAE (`Box 11`), but Box 13 of the C/O does not have the `"Third Country Invoicing"` box ticked.], [C/O is rejected as invalid under Operational Certification Procedures (OCP); full MFN duties are assessed.], [Before declaring a preference code in Box 36 for a third-country invoice transaction, verify that the C/O has `"Third Country Invoicing"` ticked and lists the third-country invoice details in Box 7/10 of the C/O.],
    [#strong[5]], [#strong[Failure to Attach Non-Manipulation Certificate for Transshipped Cargo]], [Goods originating in China (`CN`) are transshipped through Hong Kong (`HK`) or Singapore (`SG`) without a Through B/L or Certificate of Non-Manipulation, yet `ACFTA` is claimed in Box 36.], [Disallowance of preferential tariff rate during verification or Post-Clearance Audit (PCA) due to breach of Direct Consignment rules.], [Ensure compliance with Direct Consignment provisions and upload the Through B/L and Certificate of Non-Manipulation in the #strong[Scanned Document] tab.],
  )]
  , kind: table
  )

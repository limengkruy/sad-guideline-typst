== Cambodia Preferential Trade Agreement Codes (`Tariff Preference Code`)
The table below lists the standard tariff preference codes configured in #strong[ASYCUDA World] under #strong[Prakas No. 1447 MEF.BK] and Cambodia's active Free Trade Agreements:

#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Preference Code], [Agreement Name], [Eligible Origin Countries (Box 34)], [Required Proof of Origin (Box 44 / Attached Docs)],),
    table.hline(),
    [#emph[\(Blank)] `""`], [#strong[Standard MFN Tariff Rate (No Preference)]], [Any country], [None (Commercial Invoice & Packing List only)],
    [`ATIGA`], [#strong[ASEAN Trade in Goods Agreement]], [ASEAN Member States (`BN`, `ID`, `LA`, `MM`, `MY`, `PH`, `SG`, `TH`, `VN`)], [#strong[C/O Form D] (e-Form D via ASW/CNSW or paper Form D) or ASEAN-wide Self-Certification (AWSC) Origin Declaration],
    [`ACFTA`], [#strong[ASEAN--China Free Trade Area]], [China (`CN`) & ASEAN Member States], [#strong[C/O Form E]],
    [`AKFTA`], [#strong[ASEAN--Korea Free Trade Area]], [Republic of Korea (`KR`) & ASEAN Member States], [#strong[C/O Form AK]],
    [`AJCEP`], [#strong[ASEAN--Japan Comprehensive Economic Partnership]], [Japan (`JP`) & ASEAN Member States], [#strong[C/O Form AJ]],
    [`AIFTA`], [#strong[ASEAN--India Free Trade Area]], [India (`IN`) & ASEAN Member States], [#strong[C/O Form AI]],
    [`AANZFTA`], [#strong[ASEAN--Australia--New Zealand Free Trade Area]], [Australia (`AU`), New Zealand (`NZ`) & ASEAN Member States], [#strong[C/O Form AANZ]],
    [`AHKFTA`], [#strong[ASEAN--Hong Kong, China Free Trade Agreement]], [Hong Kong, China (`HK`) & ASEAN Member States], [#strong[C/O Form AHK]],
    [`CCFTA`], [#strong[Cambodia--China Free Trade Agreement (Bilateral)]], [People's Republic of China (`CN`)], [#strong[C/O Form CCFTA]],
    [`CKFTA`], [#strong[Cambodia--Korea Free Trade Agreement (Bilateral)]], [Republic of Korea (`KR`)], [#strong[C/O Form CKFTA]],
    [`RCEP`], [#strong[Regional Comprehensive Economic Partnership]], [RCEP Parties (`AU`, `BN`, `CN`, `ID`, `JP`, `KR`, `LA`, `MM`, `MY`, `NZ`, `PH`, `SG`, `TH`, `VN`)], [#strong[C/O Form RCEP] or Approved Exporter Declaration of Origin],
    [`DFQF`], [#strong[Duty-Free Quota-Free Scheme for Least Developed Countries (LDCs)]], [Eligible LDC beneficiaries or export preference tracking], [#strong[C/O Form DFQF / Form A] as applicable],
  )]
  , kind: table
  )

#divider()

== Choosing Between Overlapping FTAs (e.g., `ACFTA` vs. `CCFTA` vs. `RCEP`)
For goods originating in countries covered by multiple agreements (for example, imports from China `CN` eligible under `ACFTA`, `CCFTA`, and `RCEP`, or imports from Korea `KR` eligible under `AKFTA`, `CKFTA`, and `RCEP`):

+ #strong[Match the Specific Certificate of Origin]: The code declared in #strong[Box 36] must strictly match the specific Certificate of Origin form issued by the exporting country (e.g., if the supplier issued #strong[Form E], declare `ACFTA`\; if the supplier issued #strong[Form CCFTA], declare `CCFTA`\; if the supplier issued #strong[Form RCEP], declare `RCEP`).
+ #strong[Never Mix Agreement Codes and C/O Forms]: You cannot claim `CCFTA` tariff rates in Box 36 using a #strong[Form E] (`ACFTA`) Certificate of Origin, even if both agreements cover goods originating in China.

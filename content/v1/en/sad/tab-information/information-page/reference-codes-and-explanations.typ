== Key System Codes Displayed on the Information Page Header
=== Model of Declaration & General Regime
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([`Model of Declaration`], [`General Regime`], [Combined Box 1 Code], [Meaning and Operational Regime],),
    table.hline(),
    [`IM`], [`4`], [`IM 4`], [#strong[Importation for Home Consumption] (Direct import `4000` or ex-warehouse clearance `4071`).],
    [`IM`], [`5`], [`IM 5`], [#strong[Temporary Admission] (Inward processing `5100` or temporary import for return in same state `5300`).],
    [`IM`], [`6`], [`IM 6`], [#strong[Re-Importation] (Returning domestic goods `6121`).],
    [`IM`], [`7`], [`IM 7`], [#strong[Customs Bonded Warehousing] (Entry into bonded warehouse `7100`).],
    [`IM` / `TR`], [`8`], [`IM 8` / `TR 8`], [#strong[Customs Transit] (Inland or international cross-border transit `8000`).],
    [`EX`], [`1`], [`EX 1`], [#strong[Outright Permanent Exportation] (`1000`).],
    [`EX`], [`2`], [`EX 2`], [#strong[Temporary Exportation] (`2100`, `2200`).],
    [`EX`], [`3`], [`EX 3`], [#strong[Re-Exportation] (After inward processing `3151` or from bonded warehouse `3171`).],
  )]
  , kind: table
  )

=== Registration Serial & Assessment Serial
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Serial Field], [Typical Code], [Explanation],),
    table.hline(),
    [`Registration Serial`], [`"C"` (or `"I"` / `"E"`)], [Official ASYCUDA World declaration registration series assigned when the SAD is lodged and registered.],
    [`Assessment Serial`], [`"A"`], [Official ASYCUDA World tax liquidation / assessment series assigned when duties and taxes are calculated and locked.],
    [`Post Entry Amendment Number`], [`0`, `1`, `2`, …], [`0` indicates the initial registered/assessed SAD; `1` or higher indicates the sequential version number of an approved post-clearance amendment (`Post-Entry`).],
  )]
  , kind: table
  )

== Standard Structured Templates for `Declaration Remarks & Instructions`
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Scenario], [Recommended Structured Text Format in `Declaration Remarks & Instructions`],),
    table.hline(),
    [#strong[QIP Master List Exemption (`CPC 4000 032`)]], [`"QIP DUTY/TAX EXEMPTION UNDER CDC MASTER LIST NO. ML-2025-CDC-00841 APPROVED VIA CNSW ON 02/01/2025 FOR FACTORY PRODUCTION AT PHNOM PENH SEZ."`],
    [#strong[Partial / Split Shipment Arrival]], [`"PARTIAL SHIPMENT 1 OF 3 UNDER CONTRACT NO. SC-2025-991 (TOTAL 300 MT; THIS SAD COVERS 100 MT IN 4X40'HC CONTAINERS)."`],
    [#strong[Post-Entry Amendment (`Post Entry >= 1`)]], [`"POST-ENTRY AMENDMENT NO. 1 APPROVED PER GDCE LETTER NO. 1120/25 GDCE DATED 18/10/2025 TO AMEND BOX 33 HS CODE ON ITEM 2."`],
  )]
  , kind: table
  )

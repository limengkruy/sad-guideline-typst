== Reserved for Official Customs Use Only
All 5 sub-fields of #strong[Box D (Control by Office of Destination)] are #strong[strictly reserved for official customs administration use] (or system-populated from the #strong[Selectivity Control] and #strong[Transit Control] modules in #strong[ASYCUDA World]). Declarants and customs brokers #strong[must never manually alter or falsify] entries in Box D.

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Operational Regime], [Box D Status], [Required Official Entries],),
    table.hline(),
    [#strong[Customs Transit (`IM 8` / `TR 8`, CPC `8000`)]], [#strong[Mandatory (Customs Officer)]], [All 5 sub-fields are populated by customs officers at Departure (#strong[Box C]) and Destination (#strong[Box 53]): `Number of Affixed Customs Seals`, `Seals Identification Numbers`, `Transit Time Limit`, `Destination Control Result & Clearance Stamp`, and `Customs Inspecting Officer Name`.],
    [#strong[Red / Yellow Lane Import or Export (`IM 4`, `EX 1`, `IM 5`, `IM 7`)]], [#strong[Mandatory (Customs Examiner)]], [`Destination Control Result & Clearance Stamp` and `Customs Inspecting Officer Name` are populated from the examiner's inspection report in the #strong[Selectivity Control] tab. Seal fields are populated if containers are re-sealed after inspection or sealed for export/bonded transfer (`Number of Affixed Customs Seals`, `Seals Identification Numbers`). `Transit Time Limit` is left blank (`""`).],
    [#strong[Green Lane Automated Release (`IM 4`, `EX 1`)]], [#strong[System-Populated / Optional]], [`Destination Control Result & Clearance Stamp` reflects automated clearance status; seal and transit deadline fields remain `0` / `""` unless export sealing is required.],
  )]
  , kind: table
  )

#divider()

== Sub-Field Conditions
=== Destination Control Result & Clearance Stamp
Populated by the customs examiner or destination transit officer upon completing documentary check, X-ray scan review, physical examination, or transit arrival verification.

=== Number of Affixed Customs Seals
Mandatory (`> 0`) whenever GDCE customs seals or `E-Lock` devices are affixed/verified for customs transit (`8000`), bonded warehouse transfer (`7100`), or sealed export shipments. Set to `0` when no customs seals are affixed.

=== Seals Identification Numbers
Mandatory whenever `Number of Affixed Customs Seals` is greater than `0`\; must list every distinct seal serial number. Left blank (`""`) when `Number of Affixed Customs Seals` is `0`.

=== Transit Time Limit
Mandatory for all customs transit movements (`8000`); left blank (`""`) for direct imports (`4000`) and outright exports (`1000`).

=== Customs Inspecting Officer Name
Populated with the examining officer's official name and ID whenever an inspection or transit control action is recorded.

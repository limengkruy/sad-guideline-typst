== Standard Endorsement Elements Recorded in Box C
While #strong[Departure Office Control Endorsement] is a free-text endorsement field (`text`), Cambodian customs offices follow standardized operational notations when dispatching transit cargo:

=== Departure Office Control Endorsement
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Endorsement Element], [Standard Notation Example], [Operational Meaning],),
    table.hline(),
    [#strong[Blank (`""`)]], [`""`], [Standard state for all non-transit declarations (`IM 4`, `EX 1`, `IM 7`) and for un-dispatched draft transit declarations.],
    [#strong[Customs Seal Reference (`SEAL`)]], [`SEAL NO: GDCE-SHV-2025-09412` or `E-SEAL ID: KH-GPS-4410`], [Identifies the physical high-security bolt seal or electronic GPS tracking seal affixed to the container doors or truck compartment at the Office of Departure.],
    [#strong[Transit Time Limit (`TIME LIMIT`)]], [`TIME LIMIT: 24 HOURS (BY 16/10/2025 14:00)`], [Specifies the maximum allowed duration for the vehicle to travel from the Office of Departure to the Office of Destination (Box 53) under #strong[Article 27 of the Law on Customs (2007)].],
    [#strong[Designated Transit Corridor (`ROUTE`)]], [`ROUTE: NR4 / EXPRESSWAY KHSHV -> KHPNH`], [Specifies the mandatory highway or inland waterway corridor the carrier must follow without unauthorized deviation.],
    [#strong[Customs Escort Indicator (`ESCORT`)]], [`ESCORT: NO (BANK GUARANTEE)` or `ESCORT: YES (CUSTOMS CONVOY)`], [Indicates whether the high-risk transit consignment requires physical customs officer escort (`អមដំណើរដោយមន្ត្រីគយ`) or travels under financial guarantee/e-Seal alone.],
  )]
  , kind: table
  )

== Key Cambodian Customs Offices Acting as Offices of Departure (`Box C`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Office Code], [Customs Office Name (EN / KH)], [Typical Transit Dispatch Role],),
    table.hline(),
    [`KHSHV`], [Sihanoukville Autonomous Port Customs Branch (`សាខាគយ និងរដ្ឋាករកំពង់ផែស្វយ័តក្រុងព្រះសីហនុ`)], [Dispatches sea-containerized imports in transit to Phnom Penh Dry Ports (`ICDs`) and `SEZs`.],
    [`KHBVT`], [Bavet International Border Checkpoint (`ការិយាល័យគយ និងរដ្ឋាករច្រកទ្វារព្រំដែនអន្តរជាតិបាវិត`)], [Dispatches cross-border road cargo from Vietnam in transit to inland SEZs/ICDs or onward to Thailand.],
    [`KHPPT`], [Poipet International Border Checkpoint (`ការិយាល័យគយ និងរដ្ឋាករច្រកទ្វារព្រំដែនអន្តរជាតិប៉ោយប៉ែត`)], [Dispatches cross-border road cargo from Thailand in transit to inland SEZs/ICDs or onward to Vietnam.],
    [`KHPNH` / `KHPPN`], [Phnom Penh Autonomous Port / Dry Ports (`កំពង់ផែស្វយ័តភ្នំពេញ / កំពង់ផែស្ងួតភ្នំពេញ`)], [Dispatches outward transit cargo from inland factories/SEZs toward border exit offices (`KHSHV`, `KHBVT`, `KHPPT`).],
  )]
  , kind: table
  )

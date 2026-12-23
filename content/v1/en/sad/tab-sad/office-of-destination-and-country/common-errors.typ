== Frequent Data-Entry and Operational Errors in Box 53
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Error Symptom / Operational Problem], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[`Office of Destination not allowed for this regime`]], [The declarant populated #strong[Office of Destination Code] in Box 53 on a standard direct import (`IM 4`, `CPC 4000`) or outright export (`EX 1`, `CPC 1000`).], [Clear all three fields in Box 53 (`""`) when the declaration is not a Customs Transit regime (`IM 8` / `TR 8`). For the final country of destination of exported goods, use #strong[Box 17 (`Country of Destination`)], not Box 53.],
    [#strong[`Office of Destination must differ from Office of Departure`]], [On a transit declaration (`IM 8` / `TR 8`), the declarant selected the same customs office code in Box 53 as the Office of Lodgement/Departure in Box A (e.g., `KHSHV` in both Box A and Box 53).], [Select the actual inland or border #strong[Office of Destination Code] where the transit journey terminates (e.g., `KHPPN` or `KHPSEZ`).],
    [#strong[Transit truck arrives at a different Phnom Penh Dry Port (`ICD`) than the office code declared in Box 53]], [The broker selected Dry Port A's customs office code in Box 53, but the carrier delivered the container to Dry Port B. Because ASYCUDA World locks transit acquittal (`Box D`) to the #strong[Office of Destination Code] in Box 53, Dry Port B's customs officers cannot acquit the transit SAD.], [Before dispatching the truck at the port of departure, confirm the exact destination ICD/SEZ customs office code with the importer and carrier. If a change of destination office is unavoidable en route, the Transit Principal (Box 50) must apply to GDCE for an official amendment of Box 53 in ASYCUDA World.],
    [#strong[Confusing Box 17 (`Country of Destination`) with Box 53 (`Country of Destination Office Code`) on Transit to a Border Exit]], [On a national transit declaration (`TR 8`) moving cargo from Bavet (`KHBVT`) to Poipet (`KHPPT`) for onward export to Thailand, the declarant selected `KHPPT` as the destination office but entered `"TH"` instead of `"KH"` in #strong[Country of Destination Office Code].], [Because Poipet Customs Office (`KHPPT`) is located inside Cambodia, #strong[Country of Destination Office Code] in Box 53 must match the country of the customs office (`"KH"`), while Box 17 (`Country of Destination`) records `"TH"`.],
  )]
  , kind: table
  )

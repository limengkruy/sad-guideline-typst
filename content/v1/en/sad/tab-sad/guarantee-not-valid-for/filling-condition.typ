#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Transit Guarantee Type Code]], [#strong[Conditional (Mandatory for Transit)]], [#strong[Mandatory] on all #strong[Customs Transit Declarations (`IM 8` / `TR 8`, e.g., `CPC 8000`)] to identify the transit security guarantee mechanism or registered transit bond account. #strong[Left blank (`""`)] on standard import (`IM 4`), export (`EX 1`), and non-transit declarations.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[National or International Customs Transit (`IM 8` / `TR 8`, `CPC 8000`):]
  - Select or enter the authorized #strong[Transit Guarantee Type Code] (or registered transit guarantee account reference) in Box 52 covering the suspended duties and taxes calculated in Box 47.
+ #strong[Transit Under Customs Escort / Guarantee Waiver:]
  - When GDCE authorizes transit under physical #strong[Customs Escort (`អមដំណើរដោយមន្ត្រីគយ`)] or a statutory guarantee waiver (such as diplomatic/governmental cargo or approved SEZ/ICD operator arrangements), select the corresponding Guarantee Waiver / Escort code (`0` / `GW`) in #strong[Transit Guarantee Type Code].
+ #strong[Standard Non-Transit Declarations (`IM 4`, `EX 1`, `IM 7`):]
  - Leave #strong[Transit Guarantee Type Code] blank `""`.

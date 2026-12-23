== Mandatory for Transit Regimes vs. Blank for Non-Transit Regimes
Completing #strong[Box 50 (Principal (Transit))] is strictly governed by the declaration regime declared in #strong[Box 1 (Declaration)] and #strong[Box 37 (Customs Procedure)]:

#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Declaration Regime], [Box 1 / Box 37 Codes], [Box 50 Status], [Required Action],),
    table.hline(),
    [#strong[National or International Customs Transit]], [`TR 8` / `IM 8` in Box 1; `8000` (or `80xx`) in Box 37], [#strong[Strictly Mandatory (All 5 Sub-Fields)]], [Must populate all 5 sub-fields (`Principal Identification Code`, `Principal Name & Address`, `Authorized Representative Name`, `Place of Transit Declaration Signature`, and `Date of Transit Declaration Signature`).],
    [#strong[Direct Import for Home Consumption]], [`IM 4` (`4000`, `4071`)], [#strong[Leave Blank]], [Leave all 5 sub-fields empty (`""`); declarant signature is recorded in #strong[Box 54] instead.],
    [#strong[Temporary Admission / Inward Processing / Warehousing (At Port of Entry)]], [`IM 5` (`5100`, `5300`), `IM 7` (`7100`)], [#strong[Leave Blank (Unless Combined with Transit)]], [Leave empty (`""`) unless the movement is lodged as a customs transit operation.],
    [#strong[Outright Export / Re-Export]], [`EX 1` (`1000`), `EX 3` (`3051`, `3053`, `3071`)], [#strong[Leave Blank]], [Leave all 5 sub-fields empty (`""`).],
  )]
  , kind: table
  )

#divider()

== Sub-Field Filling Conditions
=== Principal Identification Code
Mandatory for all transit declarations (`8000`). The code must belong to an entity registered and authorized by the General Department of Customs and Excise (GDCE) to act as a Transit Principal (licensed customs broker, authorized transit carrier, SEZ developer/investor, or accredited trader).

=== Principal Name & Address
Mandatory for all transit declarations; automatically populated from the GDCE master database when a valid `Principal Identification Code` is selected.

=== Authorized Representative Name
Mandatory for all transit declarations; must state the full legal name of the individual signing the transit commitment on behalf of the Principal.

=== Place of Transit Declaration Signature
Mandatory for all transit declarations; must state the location of signature (e.g., `"SIHANOUKVILLE"`, `"BAVET"`, `"POIPET"`, `"PHNOM PENH"`).

=== Date of Transit Declaration Signature
Mandatory for all transit declarations; must be entered in `DD/MM/YYYY` format and match (or precede) the transit registration date in #strong[Box A / Box C].

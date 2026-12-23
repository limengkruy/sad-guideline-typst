#strong[2 - Exporter/Consignor] relies on the official Cambodian Taxpayer Identification Number (TIN) registry and GDCE trader accreditation directories maintained in ASYCUDA World.

=== Exporter/Consignor Code (`Exporter/Consignor Code (TIN)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Identifier Category], [Format / Structure], [Applicability & Explanation],),
    table.hline(),
    [Cambodian Registered TIN], [Alphanumeric GDT/GDCE TIN (e.g., `K001-901234567`, `L001-100234567`, or standard registered TIN string)], [Mandatory for all Cambodian legal entities exporting goods (`EX`). Links the declaration to the enterprise's tax, customs, and CNSW profile.],
    [Foreign Supplier / Consignor], [#emph[\(Leave Blank `""`)]], [Used on import declarations (`IM`) where the supplier is domiciled outside Cambodia and does not hold a Cambodian TIN.],
  )]
  , kind: table
  )

=== Trader Accreditation References (`Accreditation / ACR Type` & `Accreditation / ACR Code`)
Under Prakas No. 452 MEF.GDCE (dated 24 April 2013) and subsequent GDCE directives on the #strong[Best Trader Incentive Mechanism (BTIM)] and #strong[Authorized Economic Operator (AEO)] program, GDCE assigns special accreditation codes to compliant traders that meet strict recordkeeping, solvency, and compliance standards.

- #strong[Accreditation / ACR Type:] Identifies the category of accreditation or trader classification from the ASYCUDA World reference list (such as `BTIM` / `AEO` or authorized trader tier codes configured by GDCE).
- #strong[Accreditation / ACR Code:] Records the specific certificate or authorization code issued by GDCE to that enterprise.

#emph[\(Note: Declarants should only select an `Accreditation / ACR Type` and `Accreditation / ACR Code` when the enterprise holds an active written authorization from GDCE registered in the ASYCUDA World reference table.)]

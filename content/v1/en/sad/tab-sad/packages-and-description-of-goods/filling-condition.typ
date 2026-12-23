Box #strong[31 - Packages and Description of Goods] must be completed for every commodity item segment (`1` through #strong[5 - Items]) across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) declarations:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Field Title], [Requirement Status], [Population Method], [Applicable Procedures & Conditions],),
    table.hline(),
    [#strong[Marks and Numbers of Packages (Line 1)]], [Mandatory (M) / Conditional (C)], [Manual entry], [Required for packaged goods to state the shipping marks and numbers printed on the outer packages (or `"N/M"` / `"NO MARKS"` when packages bear no shipping marks, or `"IN BULK"` for unpackaged bulk cargo).],
    [#strong[Marks and Numbers / Container Nos. (Line 2)]], [Conditional (C) / Optional (O)], [Manual entry / Auto-populated], [Used to record additional shipping marks, pallet numbers, or the shipping container numbers (`e.g., MSKU1234567`) when the consignment is containerized (#strong[19 - Ctr.] = `1`).],
    [#strong[Number of Packages]], [Mandatory (M)], [Manual entry], [Required for every item segment. Must state the integer count of outer packages for this item line (or `0` when the item is packed inside shared packages already counted on a preceding item line). The sum across all items must equal #strong[6 - Total Packages].],
    [#strong[Kind of Packages Code]], [Mandatory (M)], [Dropdown selection / Manual entry], [Required for every item segment. Identifies the 2-character UN/ECE Recommendation No. 21 package type code (such as `CT`, `PK`, `PX`, `BG`, `DR`, or `NE`).],
    [#strong[Kind of Packages Name]], [Mandatory (M)], [Auto-populated / Read-only], [Automatically populated by ASYCUDA World with the full package type name corresponding to #strong[Kind of Packages Code].],
    [#strong[HS Tariff Description]], [Mandatory (M)], [Auto-populated / Read-only], [Automatically populated by ASYCUDA World with the standard Cambodian Customs Tariff (AHTN) nomenclature description based on the code entered in #strong[33 - Commodity Code].],
    [#strong[Commercial Description of Goods]], [Mandatory (M)], [Manual entry], [Required for every item segment. Must state the specific commercial and technical description of the goods (brand, model, grade, material composition, dimensions, capacity, and serial/chassis numbers where applicable).],
  )]
  , kind: table
  )

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Confusing Country of Dispatch/Export (Box 15) with Country of Origin (Box 34a)]], [Japanese-manufactured machinery (`JP`) shipped from a regional warehouse in Singapore (`SG`) is mistakenly declared with #strong[Country of Origin Code (34a)] = `SG`.], [Always verify the actual country of manufacture/origin on the commercial invoice, Certificate of Origin, and physical product nameplate. Declare `SG` in Box 15 (Dispatch/Export) and `JP` in Box 34a (Origin).],
    [#strong[\2. Entering `"M"` (Multiple) or `"EU"` in Country of Origin Code (34a)]], [Declarant enters `"M"` in Box 34a because an invoice line groups items from multiple countries, or enters `"EU"` instead of the specific European member state (`DE`, `FR`, `IT`).], [Box 34a requires a specific 2-letter ISO 3166-1 alpha-2 country code for each item line. Split multi-origin goods into separate item lines on the SAD.],
    [#strong[\3. Mismatch between Box 34a and the Certificate of Origin (Form D / Form E / Form RCEP)]], [Declarant claims `ACFTA` in Box 36 with a Form E issued in China (`CN`), but accidentally selects `HK` or `TW` in #strong[Country of Origin Code (34a)].], [Cross-check #strong[Country of Origin Code (34a)] against Box 1 / issuing country of the Certificate of Origin before validating the SAD.],
    [#strong[\4. Declaring foreign origin on domestic Cambodian exports (`EX 1`)]], [Declarant enters the destination country code (e.g., `US` or `DE`) in #strong[Country of Origin Code (34a)] on an export SAD instead of `KH`.], [On outright export declarations (`EX 1`) of goods produced in Cambodia, #strong[Country of Origin Code (34a)] must be `KH` (while the destination country is entered in Box 17a).],
  )]
  , kind: table
  )

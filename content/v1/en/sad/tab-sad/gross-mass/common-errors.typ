#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering Gross Mass smaller than Net Mass (`Box 35 < Box 38`)]], [Declarant transposes the gross weight and net weight figures from the Packing List, entering a smaller number in #strong[Gross Mass (kg)] (Box 35) than in Box 38. ASYCUDA World blocks registration with a validation error.], [Always verify that #strong[Gross Mass (kg)] in Box 35 is greater than or equal to #strong[Net Mass (kg)] in Box 38 (`Box 35 >= Box 38`).],
    [#strong[\2. Entering weight in Metric Tons (`MT`) without converting to Kilograms (`kg`)]], [The Bill of Lading states `25.400 MT` (25,400 kg), and the declarant enters `25.4` in #strong[Gross Mass (kg)]. This causes a severe manifest write-off mismatch and distorted freight apportionment.], [Multiply weights stated in Metric Tons (`MT`) by `1,000` before entering #strong[Gross Mass (kg)] in Box 35 (`25400.0`).],
    [#strong[\3. Including the shipping container's empty tare weight (entering SOLAS VGM in Box 35)]], [Declarant copies the Verified Gross Mass (`VGM = Cargo Gross + Container Tare`) from the shipping line document instead of the cargo gross weight on the Bill of Lading.], [Always enter the #strong[Cargo Gross Weight] (excluding the ISO container's empty tare weight) matching the Bill of Lading and Packing List.],
    [#strong[\4. Entering the total B/L gross weight on every item line of a multi-item SAD]], [On a 3-item declaration with a total B/L gross weight of `10,000 kg`, the declarant enters `10000.0` in #strong[Gross Mass (kg)] on Item 1, Item 2, and Item 3 (resulting in a total of `30,000 kg`).], [Enter only the individual item's gross weight in Box 35 on each item line so that the sum across all items equals `10,000 kg`.],
  )]
  , kind: table
  )

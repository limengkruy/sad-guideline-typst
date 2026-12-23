#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error], [Cause & Operational Impact], [Prevention & Corrective Action],),
    table.hline(),
    [#strong[\1. Entering the Master B/L instead of the House B/L (or vice versa) registered in the Manifest]], [Declarant types the Master Bill of Lading (`MBL`) number in #strong[Transport Document / Previous Declaration No.], whereas the freight forwarder registered the deconsolidated House Bill of Lading (`HBL`) in the ASYCUDA World Cargo Manifest. ASYCUDA World reports `"Waybill not found"`.], [Always check the exact waybill number registered in the ASYCUDA World Cargo Manifest module (`tab-write-off`) before completing Box 40.],
    [#strong[\2. Entering the B/L number instead of the Previous SAD number on a `4071` or `3151` declaration]], [When clearing goods out of a bonded warehouse (`CPC 4071`) or re-exporting temporary admission goods (`CPC 3151`), the declarant enters the original ocean B/L number instead of the previous `IM 7` or `IM 5` SAD registration number.], [Whenever the last two digits of Box 37 (`Extended Procedure Code`) are not `00`, Box 40 must reference the #strong[Previous SAD Registration Number] (and its item line number in #strong[Split / Line Indicator (S/L)]) so that ASYCUDA World can deduct the suspense stock balance.],
    [#strong[\3. Typographical discrepancies in B/L prefix, spaces, or hyphens]], [The carrier manifested the B/L as `SITGSHV2604891`, but the declarant types `SITG-SHV-2604891` or `SHV2604891` in #strong[Transport Document / Previous Declaration No.].], [Use the ASYCUDA World autocomplete/manifest lookup to select the exact character string registered in the electronic manifest.],
    [#strong[\4. Omitting the previous SAD item line number in Split / Line Indicator (S/L)]], [When writing off a multi-item `IM 7` warehouse declaration, the declarant leaves #strong[Split / Line Indicator (S/L)] blank or enters the wrong item line number, causing a stock write-off mismatch against HS code and net mass.], [Verify the exact item number (`1`, `2`, `3`, etc.) on the previous SAD that corresponds to the goods being discharged and enter it in #strong[Split / Line Indicator (S/L)].],
  )]
  , kind: table
  )

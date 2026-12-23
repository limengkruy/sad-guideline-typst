Completion of #strong[A - OFFICE OF LODGEMENT/DESTINATION] relies on official GDCE customs office identifiers and standard ASYCUDA World declaration registration series codes. Declarants should always select the active code from the live ASYCUDA World dropdown list, as office codes may be updated when new border checkpoints, dry ports, or Special Economic Zones (SEZs) are commissioned by the General Department of Customs and Excise.

=== Representative Cambodian Customs Office Codes (`Office Code`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Sample Code], [Customs Office / Checkpoint Description], [Typical Mode / Operational Role],),
    table.hline(),
    [`KHPNH`], [Phnom Penh Customs and Excise Branch / Inland Clearance Facilities], [Inland clearance, river port, dry ports, and postal/courier clearance],
    [`KHKOS` / `KHSHV`], [Sihanoukville Autonomous Port (PAS) Customs and Excise Office], [Maritime containerized and bulk sea cargo clearance],
    [`KHTIA` / `KHPNHAP`], [Techo / Phnom Penh International Airport Customs and Excise Office], [Air cargo and express consignment clearance],
    [`KHBAV`], [Bavet International Border Checkpoint Customs Office], [Road freight clearance and transit on the Cambodia--Vietnam border],
    [`KHPOI`], [Poipet International Border Checkpoint Customs Office], [Road and rail freight clearance on the Cambodia--Thailand border],
  )]
  , kind: table
  )

#emph[\(Note: In ASYCUDA World, individual sub-branches, dry ports, and SEZ customs offices use specific five-character or extended alphanumeric codes assigned by GDCE. Always verify the exact code assigned to the facility where the goods are manifested.)]

=== Declaration Registration Series Codes (`Pre-lodged Serial` & `Register Serial`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Serial Code], [Series Name], [Operational Meaning],),
    table.hline(),
    [`C`], [Commercial / Standard Registration Series], [Assigned in #strong[Register Serial] when a complete SAD is officially registered for customs clearance and tax assessment.],
    [`I` / `P`], [Pre-lodged / Advance Declaration Series], [Assigned in #strong[Pre-lodged Serial] when a declaration is submitted prior to physical cargo arrival under pre-arrival processing rules, prior to conversion to the `C` series upon arrival confirmation.],
  )]
  , kind: table
  )

=== Date and Manifest Reference Formats
- #strong[Date Fields (`Pre-lodged Date`, `Arrival/Departure Date`, `Register Date`):] Standard `DD/MM/YYYY` calendar format (for example, `18/03/2025`).
- #strong[Manifest Reference (`Manifest Reference`):] Formatted as `YYYY OFFICE NNNN` (Registration Year + Customs Office Code + Sequential Manifest Number, such as `2025 KHKOS 1042`).

== Step-by-Step Filling Method
=== Customs Bonded Warehouse Code
+ #strong[Select from the ASYCUDA World Warehouse Reference Table:]
  - When declaring a warehousing procedure (`IM 7`, `CPC 7100`) or an ex-warehouse procedure (`CPC 4071`, `3171`), click the dropdown or press `F4` in #strong[Customs Bonded Warehouse Code].
  - Select the active alphanumeric warehouse code assigned by GDCE to the licensed public, private, or special bonded warehouse (for example, `WHPNH012` for a licensed bonded warehouse in Phnom Penh or `WHSHV004` in Sihanoukville).
+ #strong[Verify License Status and Ownership (for Private Bonded Warehouses):]
  - For a #strong[Private Bonded Warehouse (Category B)], verify that the Importer TIN in Box 8 matches the authorized warehouse operator TIN registered in ASYCUDA World.
+ #strong[Leave Blank for Non-Warehousing Regimes:]
  - Do not confuse #strong[Box 49 (Identification of Warehouse)] with #strong[Box 30 (`Location of Goods`)]. Temporary customs transit sheds, container terminals, and dry ports where goods await standard `IM 4 (4000)` clearance belong in #strong[Box 30], whereas #strong[Box 49] is reserved exclusively for customs bonded warehousing regimes (`71xx` / `xx71`).

=== Authorized Warehousing Period (Days)
+ #strong[Enter Approved Storage Duration in Days:]
  - For warehousing entry declarations (`IM 7`, `CPC 7100`), enter the number of authorized calendar days as an integer (e.g., `365` for 1 year, or `730` for 2 years under Prakas No. 106 MEF).
  - For petroleum or perishable commodities subject to shorter regulatory storage windows, enter the specific number of days (`90` or `180`) stipulated in the GDCE warehouse authorization.

== Technical Validation Specifications
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Field Title (EN)], [Field Title (KH)], [Data Type], [Format & Validation Rules],),
    table.hline(),
    [`Customs Bonded Warehouse Code`], [`កូដឃ្លាំងគយមានដែនកំណត់`], [`text`], [Uppercase alphanumeric code (`5–10` characters) validated against the active GDCE Bonded Warehouse table; or `""` when not applicable.],
    [`Authorized Warehousing Period (Days)`], [`រយៈពេលរក្សាទុកក្នុងឃ្លាំង (ចំនួនថ្ងៃ)`], [`number`], [Non-negative integer (`0` to `730` days). Mandatory `> 0` when `Box 1 = IM 7`.],
  )]
  , kind: table
  )

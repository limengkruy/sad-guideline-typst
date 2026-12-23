== Frequent Errors in Box 49 and How to Resolve Them
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Error Message / Operational Issue], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[`Warehouse code not allowed for this procedure`]], [The declarant entered a terminal/shed code in Box 49 on a standard direct import (`IM 4`, `CPC 4000`), confusing #strong[Box 49 (Identification of Warehouse)] with #strong[Box 30 (`Location of Goods`)].], [Clear Box 49 (`""` and `0`) for direct imports (`CPC 4000`) and enter the physical port/terminal location code in #strong[Box 30 (`Goods Location Code`)] instead.],
    [#strong[`Warehouse code mandatory for procedure 7100 / 4071`]], [The declarant selected a warehousing procedure in Box 37 (`7100`, `4071`, `3171`), but left #strong[Customs Bonded Warehouse Code] in Box 49 empty.], [Select the valid #strong[Customs Bonded Warehouse Code] from the ASYCUDA World lookup list in Box 49 and enter the #strong[Authorized Warehousing Period (Days)] (for `7100`).],
    [#strong[`Warehouse stock balance insufficient` / `Previous declaration warehouse mismatch` on `CPC 4071`]], [On an ex-warehouse import declaration (`CPC 4071`), the #strong[Customs Bonded Warehouse Code] in Box 49 does not match the warehouse code recorded on the original `IM 7` declaration referenced in Box 40.], [Check the original `IM 7 (7100)` SAD in Box 40 and ensure the exact same #strong[Customs Bonded Warehouse Code] is entered in Box 49.],
    [#strong[`Importer TIN not authorized for Private Warehouse`]], [A Category B Private Bonded Warehouse code was entered in Box 49, but the Importer TIN in Box 8 belongs to a different company.], [Only the licensed holder of a Category B Private Bonded Warehouse may deposit or clear goods under that warehouse code. Verify Box 8 (`Importer Identification Number (TIN)`).],
    [#strong[Overstay / Expired Warehousing Period Penalty]], [Goods remained in the bonded warehouse beyond the #strong[Authorized Warehousing Period (Days)] declared in Box 49 without filing an extension request or ex-warehouse declaration prior to expiry.], [Submit a formal written application to GDCE for a storage period extension #strong[before] the authorized days in Box 49 expire, or immediately lodge an `IM 4 (4071)` / `EX 3 (3171)` declaration. Goods abandoned past the statutory limit are subject to customs auction under Article 49 of the Law on Customs.],
  )]
  , kind: table
  )

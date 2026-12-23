#strong[Box 49 (Identification of Warehouse)] is tightly coupled with the declaration model, customs procedure code, previous declaration reference, and guarantee fields in #strong[ASYCUDA World].

== Key Cross-Field Validation Matrix
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related SAD Box / Section], [Related Field Title], [Cross-Field Validation Logic],),
    table.hline(),
    [#strong[Box 1 --- Declaration]], [`Declaration Type Code` & `Customs Regime Code`], [If `Box 1 = IM 7` (Customs Warehousing), both #strong[Customs Bonded Warehouse Code] and #strong[Authorized Warehousing Period (Days)] in Box 49 are mandatory. If `Box 1 = IM 4` or `EX 1` with no previous warehousing procedure (`00`), Box 49 must be left blank.],
    [#strong[Box 37 --- Customs Procedure]], [`Extended Procedure Code (4-digit)`], [Any procedure code beginning with `71`, `72`, or `73` (entry into warehouse) or ending with `71`, `72`, or `73` (e.g., `4071` clearance from warehouse, `3171` re-export from warehouse, `7171` warehouse transfer) #strong[requires] a valid #strong[Customs Bonded Warehouse Code] in Box 49.],
    [#strong[Box 40 --- Transport Document / Previous Declaration]], [`Transport Document / Previous Declaration No.`], [For ex-warehouse declarations (`CPC 4071`, `3171`), Box 40 must reference the original `IM 7` SAD registration number, and the #strong[Customs Bonded Warehouse Code] in Box 49 must match the warehouse code recorded on that original `IM 7` declaration.],
    [#strong[Box 30 --- Location of Goods]], [`Goods Location Code`], [While Box 30 identifies the physical terminal/shed where goods are located at the time of inspection, Box 49 identifies the legal customs bonded warehouse account under which duty is suspended. For goods stored inside a bonded warehouse, Box 30 and Box 49 must refer to compatible locations under the same supervising customs office (Box A).],
    [#strong[Box 8 --- Importer / Consignee]], [`Importer Identification Number (TIN)`], [For Private Bonded Warehouses (Category B) and Duty-Free Shop Bonded Warehouses, ASYCUDA World verifies that the Importer TIN in Box 8 is authorized to deposit or withdraw goods under the declared #strong[Customs Bonded Warehouse Code].],
    [#strong[Box B --- Accounting Details]], [`Guarantee Amount (KHR)` & `Guarantee Date`], [Placing goods into a customs bonded warehouse (`IM 7`) requires an active warehouse financial security/bank guarantee covering the suspended duties and taxes recorded in Box B.],
  )]
  , kind: table
  )

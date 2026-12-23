== Best Practices for Managing Customs Bonded Warehouse Declarations
+ #strong[Box 30 (`Location of Goods`) vs. Box 49 (`Identification of Warehouse`):]

  - One of the most frequent mistakes made by new customs declarants is entering a port container terminal or dry port code into #strong[Box 49] on a regular `IM 4 (4000)` declaration.
  - #strong[Rule of Thumb:]
    - #strong[Box 30 (`Location of Goods`)] is completed on #strong[every] SAD to tell customs examiners where the cargo is physically resting for inspection.
    - #strong[Box 49 (`Identification of Warehouse`)] is completed #strong[only] when the Customs Procedure Code in Box 37 involves a licensed #strong[Customs Bonded Warehouse] (`71xx`, `72xx`, `73xx`, `4071`, `3171`).

+ #strong[Partial Withdrawals (`Ex-Warehouse` Split Clearances):]

  - Goods entered into a bonded warehouse on a single `IM 7 (7100)` SAD may be withdrawn in multiple partial lots over time using separate `IM 4 (4071)` or `EX 3 (3171)` declarations.
  - On each partial withdrawal SAD, ensure that:
    - #strong[Box 49 (`Customs Bonded Warehouse Code`)] matches the original `IM 7` warehouse code;
    - #strong[Box 40 (`Transport Document / Previous Declaration No.`)] cites the original `IM 7` registration number and line item; and
    - The packages (`Box 31`), gross/net weight (`Box 35`/`38`), and supplementary units (`Box 41`) do not exceed the remaining un-cleared stock in the ASYCUDA warehouse ledger.

+ #strong[Transfer of Ownership Inside a Bonded Warehouse:]

  - Under #strong[Article 46 of the Law on Customs (2007)] and #strong[Prakas No. 106 MEF], transferring ownership of goods stored in a Public Bonded Warehouse (Category A) or transferring goods between two bonded warehouses (`CPC 7171`) requires prior written authorization from GDCE and a corresponding SAD update referencing both the primary warehouse (Box 49) and any secondary warehouse (Box 44 `Additional Warehouse Code`).

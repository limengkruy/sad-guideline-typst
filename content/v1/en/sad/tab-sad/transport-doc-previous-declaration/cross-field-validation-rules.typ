ASYCUDA World performs real-time electronic cross-checking between Box 40 (#strong[40 - Transport Document / Previous Declaration]) and the procedure, package, weight, and manifest modules:

+ #strong[Box 40 vs. Box 37 (`procedure` --- 37 - Customs Procedure):]
  - If the #strong[Extended Procedure Code (4-digit)] in Box 37 has a previous procedure code of `00` (e.g., `4000`, `5100`, `7100`, `1000`), ASYCUDA World validates #strong[Transport Document / Previous Declaration No.] against the #strong[Cargo Manifest Module] (waybill / B/L / AWB).
  - If the #strong[Extended Procedure Code (4-digit)] in Box 37 has a non-zero previous procedure code (e.g., `4071`, `3171`, `4051`, `3151`, `6010`), ASYCUDA World requires #strong[Transport Document / Previous Declaration No.] to reference a valid #strong[Previous SAD Registration Number] corresponding to that prior regime (e.g., an `IM 7` declaration for `4071` or an `IM 5` declaration for `3151`).
+ #strong[Box 40 vs. Box 31 (`packages-and-description-of-goods`) & Box 35 (`gross-mass`) & Write-Off Tab (`tab-write-off`):]
  - The total number of packages (Box 31) and #strong[Gross Mass (kg)] (Box 35) declared across all items linked to the same #strong[Transport Document / Previous Declaration No.] cannot exceed the remaining available balance of packages and gross weight on that manifest waybill or previous SAD item line.
+ #strong[Box 40 vs. Box 44 / Attached Documents (`tab-attached-document`):]
  - The Bill of Lading (`B/L`), Air Waybill (`AWB`), or Previous SAD referenced in Box 40 must match the transport document or prior declaration listed in the Attached Documents tab (`tab-attached-document`).
+ #strong[Box 40 vs. Box 49 (`identification-of-warehouse` --- 49 - Identification of Warehouse):]
  - When discharging goods from a Customs Bonded Warehouse (`CPC 4071` or `3171`), the warehouse code in Box 49 must match the bonded warehouse in which the goods were stored under the previous `IM 7` SAD referenced in Box 40.

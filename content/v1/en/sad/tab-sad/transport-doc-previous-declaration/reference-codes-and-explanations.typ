=== 1. Document Reference Formats in Box 40 by Customs Procedure (Box 37)
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Box 37 Extended Procedure Code], [Regime Scenario], [Required Entry in Transport Document / Previous Declaration No.], [Typical Entry in Split / Line Indicator (S/L)],),
    table.hline(),
    [`4000`], [Direct Import for Home Use], [Bill of Lading (`B/L`), Air Waybill (`AWB`), or Road Manifest Waybill No. (e.g., `SITGSHV2604891`)], [`""` (Full waybill) or `"S"` / `"1"` (Split clearance)],
    [`7100`], [Direct Entry into Customs Bonded Warehouse (`IM 7`)], [Bill of Lading (`B/L`), Air Waybill (`AWB`), or Road Manifest Waybill No.], [`""` (Full waybill)],
    [`4071`], [Home Use Clearance from Bonded Warehouse (`IM 4` ex-`IM 7`)], [Previous `IM 7` SAD Registration Number (e.g., `KHSHV 2025 I 14520`)], [Item line number of the previous `IM 7` SAD (e.g., `"1"`, `"2"`)],
    [`3171`], [Re-Export from Bonded Warehouse (`EX 3` ex-`IM 7`)], [Previous `IM 7` SAD Registration Number (e.g., `KHPNH 2025 I 88310`)], [Item line number of the previous `IM 7` SAD (e.g., `"1"`)],
    [`3151` / `3152`], [Re-Export after Temporary Admission / Inward Processing (`EX 3` ex-`IM 5`)], [Previous `IM 5` SAD Registration Number (e.g., `KHPNH 2025 I 62104`)], [Item line number of the previous `IM 5` SAD (e.g., `"1"`)],
    [`1000`], [Outright Export (`EX 1`)], [Export Booking / Bill of Lading / Air Waybill / Road Waybill Reference], [`""`],
  )]
  , kind: table
  )

#divider()

=== 2. Split / Line Indicator (S/L) Codes and Usage
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Split / Line Indicator (S/L)], [Meaning & Operational Application],),
    table.hline(),
    [`""` (Blank)], [Full clearance of the entire Bill of Lading / Air Waybill on a single SAD.],
    [`"1"`, `"2"`, `"3"`, …], [Specific #strong[item line number] of the previous SAD being written off (e.g., clearing Item Line `1` of previous bonded warehouse declaration `KHSHV 2025 I 14520`).],
    [`"S"` / `"S1"`, `"S2"`], [#strong[Split manifest clearance] where a single Bill of Lading is cleared across multiple SADs (partial clearance).],
  )]
  , kind: table
  )

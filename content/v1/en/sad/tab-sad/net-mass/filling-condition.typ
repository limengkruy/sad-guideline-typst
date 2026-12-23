== Mandatory Status Across All Regimes
#strong[Box 38 (Net Mass (kg))] is #strong[strictly mandatory] for every item line on every SAD (`IM`, `EX`, and `TR` declarations) in #strong[ASYCUDA World]. Even when the commodity's supplementary statistical unit in #strong[Box 41 (Supplementary Units)] is expressed in pieces (`U`/`NMB`), pairs (`2U`), liters (`LTR`), or square meters (`MTK`), the net mass in kilograms must still be declared in #strong[Box 38].

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Commodity / Packaging Scenario], [Box 38 Status], [Required Declaration Rule],),
    table.hline(),
    [#strong[Packaged Goods (Cartons, Cases, Drums, Bags, Pallets)]], [#strong[Mandatory]], [Declare the actual weight of the goods alone in `kg`, excluding cartons, wooden crates, pallets, bottles/cans (unless inseparable under specific tariff rules), and strapping.],
    [#strong[Unpacked Bulk Goods (Grain, Cement, Coal, Petroleum, Steel Coils)]], [#strong[Mandatory]], [Declare the exact net bulk weight in `kg`. When shipped completely loose without any packaging (`NE`, `VL`, `VQ`, `VG`, `VR`, `VY` in Box 31), `Net Mass (kg)` in Box 38 equals `Gross Mass (kg)` in Box 35.],
    [#strong[Retail-Packaged Liquids / Foodstuffs in Immediate Containers]], [#strong[Mandatory]], [Declare the net weight of the product (or drained net weight where specified by the HS Explanatory Notes and Commercial Invoice/Packing List), ensuring consistency with the Certificate of Origin and CVDS valuation basis.],
    [#strong[Very Light Goods Weighing Less Than 1 Kilogram]], [#strong[Mandatory]], [Declare the exact decimal fraction in kilograms (up to 3 decimal places, e.g., `0.250` for 250 grams); never enter `0`.],
  )]
  , kind: table
  )

#divider()

== Field-Specific Conditions
=== Net Mass (kg)
+ #strong[Multi-Item Packing List Allocation]: If a single Commercial Invoice or Packing List states only a combined total net weight across multiple HS tariff lines, the declarant must obtain an itemized net weight breakdown from the supplier/importer so that each SAD item line declares its own accurate `Net Mass (kg)`.
+ #strong[Alignment with Certificate of Origin (C/O)]: When a preferential tariff rate is claimed in #strong[Box 36], the net weight (or gross weight, depending on the C/O form's quantity field) declared in #strong[Box 38] must match the weight certified on the C/O.

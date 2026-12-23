#strong[20 - Delivery Terms (Incoterms)] uses standard ICC Incoterms three-letter codes and GDCE geographical situation codes maintained in ASYCUDA World.

=== ICC Incoterms Codes (`Incoterms Code (Sub-box 1)`)
#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([Code], [Official Incoterms Name], [Transport Mode], [Impact on Import Customs Valuation (`CIF` Basis in Cambodia)],),
    table.hline(),
    [`EXW`], [Ex Works], [Any mode], [Invoice excludes export inland haulage, loading, international freight, and insurance; all must be added in the Valuation Note.],
    [`FCA`], [Free Carrier], [Any mode], [Invoice excludes international freight and insurance; both must be added in the Valuation Note.],
    [`FAS`], [Free Alongside Ship], [Sea / Inland waterway], [Invoice excludes vessel loading, ocean freight, and insurance; all must be added in the Valuation Note.],
    [`FOB`], [Free On Board], [Sea / Inland waterway], [Invoice includes costs up to loading on board at foreign port; ocean freight and insurance must be added in the Valuation Note.],
    [`CFR`], [Cost and Freight], [Sea / Inland waterway], [Invoice includes cost and ocean freight to named Cambodian port; cargo insurance must be added in the Valuation Note.],
    [`CIF`], [Cost, Insurance and Freight], [Sea / Inland waterway], [Invoice already includes cost, cargo insurance, and ocean freight to named Cambodian port.],
    [`CPT`], [Carriage Paid To], [Any mode], [Invoice includes carriage to named destination; cargo insurance must be added in the Valuation Note.],
    [`CIP`], [Carriage and Insurance Paid To], [Any mode], [Invoice already includes carriage and insurance to named destination.],
    [`DAP`], [Delivered at Place], [Any mode], [Invoice includes carriage to named place; verify insurance and any post-importation inland transport rules.],
    [`DPU`], [Delivered at Place Unloaded], [Any mode], [Invoice includes carriage and unloading at named place (formerly `DAT`).],
    [`DDP`], [Delivered Duty Paid], [Any mode], [Seller bears all costs up to destination inside Cambodia.],
  )]
  , kind: table
  )

=== Geographical Situation Codes (`Situation Code (Sub-box 3)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Code], [Meaning], [Example],),
    table.hline(),
    [`1`], [Named place of delivery is #strong[inside Cambodia]], [`CIF` --- `Sihanoukville` (`1`) on import; `FOB` --- `Sihanoukville` (`1`) on export],
    [`2`], [Named place of delivery is #strong[outside Cambodia]], [`FOB` --- `Shenzhen` (`2`) on import; `CIF` --- `Hamburg` (`2`) on export],
  )]
  , kind: table
  )

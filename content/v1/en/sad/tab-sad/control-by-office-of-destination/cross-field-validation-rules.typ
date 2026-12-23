#strong[Box D (Control by Office of Destination)] interacts directly with transit, container, selectivity, and guarantee boxes across the SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Selectivity Control Tab (`tab-selectivity-control`)]], [For import and export declarations routed to Red, Yellow, or Blue channels, the assigned customs examiner's name (`Customs Inspecting Officer Name`), seal numbers, and inspection findings (`Destination Control Result & Clearance Stamp`) in Box D are synchronized with the #strong[Selectivity Control] tab.], [#strong[Automated Synchronization]: Rerouting to Green Lane and issuance of the Assessment Notice (`Box B`) cannot proceed until the examiner records a `"CONFORM"` result in the Selectivity Control / Box D workflow.],
    [#strong[Box C --- Office of Departure & Box 53 --- Office of Destination]], [On a customs transit SAD (`8000`), the `Number of Affixed Customs Seals`, `Seals Identification Numbers`, and `Transit Time Limit` recorded at #strong[Box C (Office of Departure)] are verified upon arrival at #strong[Box 53 (Office of Destination)] and endorsed in #strong[Box D].], [#strong[End-to-End Seal Reconciliation]: Any mismatch between departure seal serials in Box C and arrival seal serials in Box D blocks transit acquittal.],
    [#strong[Box 50 --- Principal (Transit) & Box 52 / Box B --- Transit Guarantee]], [A satisfactory `"CONFORM / ACQUITTED"` control endorsement in #strong[Box D] by the Office of Destination is the mandatory legal trigger that discharges the #strong[Transit Principal's] liability in #strong[Box 50] and releases the encumbered transit guarantee in #strong[Box 52 / Box B].], [#strong[Automated Guarantee Release]: Revolving bank guarantees remain locked until Box D transit control is completed.],
    [#strong[Containers Tab (`tab-containers`) & Box 31 (`container-ids`)]], [For containerized transit or export cargo (`Box 19 = 1`), the `Number of Affixed Customs Seals` in Box D must be at least equal to the number of containers declared in #strong[Box 31] and the #strong[Containers] tab (at least 1 customs seal per container).], [#strong[Container Seal Check]: Ensures every container in the consignment is secured under customs seal.],
    [#strong[Vehicles Tab (`tab-vehicles`) & Box 18 / Box 21]], [During physical inspection of imported vehicles (or transit trucks), the inspecting officer verifies the VIN/chassis numbers in the #strong[Vehicles] tab and transport registration numbers in #strong[Box 18] before stamping `"CONFORM"` in #strong[Box D].], [#strong[Physical Verification Gate]: Prevents release of unverified vehicles.],
  )]
  , kind: table
  )

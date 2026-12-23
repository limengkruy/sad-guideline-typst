#strong[Box 50 (Principal (Transit))] is validated against all other transit-control boxes on the SAD:

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Related Box / Tab], [Cross-Validation Rule], [System / Audit Enforcement],),
    table.hline(),
    [#strong[Box 1 --- Declaration & Box 37 --- Customs Procedure]], [Box 50 is required if and only if #strong[Box 1] indicates a transit declaration (`TR` or `IM 8`) and #strong[Box 37] declares a transit procedure code (`8000` / `80xx`).], [#strong[Hard Regime Check]: ASYCUDA World enforces mandatory completion of Box 50 for `8000` and keeps it blank for `4000` / `1000`.],
    [#strong[Box 52 --- Guarantee & Box B --- Accounting Details (`guarantee-amount`)]], [The Transit Principal identified in #strong[Box 50] must hold a valid, active customs transit guarantee (bank guarantee, cash deposit, or ACTS regional transit guarantee) declared in #strong[Box 52] and #strong[Box B] sufficient to cover 100% of the suspended duties and taxes on the transit cargo.], [#strong[Hard Guarantee Check]: Transit SAD cannot be assessed or released if the Principal's guarantee in Box 52 / Box B is invalid, expired, or has insufficient balance.],
    [#strong[Box C --- Office of Departure & Box 29 --- Office of Entry/Exit]], [The `Place of Transit Declaration Signature` and `Date of Transit Declaration Signature` in Box 50 must correspond to the Customs Office of Departure (#strong[Box C / Box 29]) where the transit movement originates.], [#strong[Officer Verification]: Departure customs officer verifies the Principal's authorization before affixing customs seals in #strong[Box D / Box C].],
    [#strong[Box 51 --- Intended Offices of Transit & Box 53 --- Office of Destination]], [The legal undertaking signed in #strong[Box 50] binds the Principal to transport the cargo via the route/border offices specified in #strong[Box 51] and present the cargo at the exact #strong[Customs Office of Destination (Box 53)] within the transit time limit set in #strong[Box C / Box D].], [#strong[Transit Acquittal Tracking]: Until the Office of Destination (Box 53) records satisfactory arrival and intact seals in ASYCUDA World, the Principal in Box 50 remains legally liable and their guarantee remains encumbered.],
    [#strong[Box 14 --- Declarant/Representative & Box 54 --- Place and Date / Signature]], [When a licensed customs broker acts as both Declarant (#strong[Box 14]) and Transit Principal (#strong[Box 50]), the identification codes and representative details in Box 14, Box 50, and Box 54 must be consistent.], [#strong[Broker Accreditation Check]: Verifies that the broker holds transit principal authorization.],
  )]
  , kind: table
  )

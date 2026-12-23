ASYCUDA World enforces strict mathematical and documentary cross-field checks on Box 35 (#strong[35 - Gross Mass (kg)]):

+ #strong[Box 35 vs. Box 38 (`net-mass` --- 38 - Net Mass (kg)):]
  - For every item line on the SAD, #strong[Gross Mass (kg)] in Box 35 must be #strong[greater than or equal to] #strong[Net Mass (kg)] in Box 38:
    $ upright("Box 35 (Gross Mass)") gt.eq upright("Box 38 (Net Mass)") $
  - For packaged goods (where Box 31 declares cartons, boxes, drums, bags, or pallets), #strong[Gross Mass (kg)] should strictly exceed #strong[Net Mass (kg)] (`Box 35 > Box 38`) to account for packaging weight. Equality (`Box 35 = Box 38`) is valid only for unpackaged bulk cargo or self-propelled vehicles/machinery shipped without packaging.
+ #strong[Sum of Box 35 Across All Items vs. Cargo Manifest / Write-Off Tab (`tab-write-off`):]
  - The total gross mass of all item lines on the SAD ($sum upright("Box 35")_i$) must match the gross weight of the Bill of Lading / Air Waybill being written off in the ASYCUDA World Cargo Manifest module (or the exact portion being cleared in a partial clearance). Any discrepancy prevents automated manifest write-off.
+ #strong[Box 35 vs. Valuation Note Tab (`tab-valuation-note`):]
  - When freight or other weight-based additions/deductions on the Valuation Note are apportioned by gross weight, ASYCUDA World uses each item's share of total #strong[Gross Mass (kg)] ($upright("Box 35")_i\/sum upright("Box 35")$) to calculate the item's customs value in Box 46.
+ #strong[Box 35 vs. Weighbridge & Container Data (`tab-container`):]
  - #strong[Gross Mass (kg)] in Box 35 #strong[excludes] the empty tare weight of shipping containers (e.g., \~`2,200 kg` for a `20'` container or \~`3,800 kg` for a `40'` container). When comparing against a container VGM (Verified Gross Mass) or weighbridge ticket, the container tare weight is subtracted first.

== Overview and Purpose
#strong[Box 49 (Identification of Warehouse)] is a regime-specific declaration field on the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system of the General Department of Customs and Excise of Cambodia (GDCE). It is used to declare the registered #strong[Customs Bonded Warehouse Code] and the #strong[Authorized Warehousing Period (Days)] whenever goods are placed into, transferred between, or cleared from a licensed customs bonded warehouse (`ឃ្លាំងគយមានដែនកំណត់`) under #strong[Articles 43 to 50 of the Law on Customs (2007)] and #strong[Prakas No. 106 MEF (dated 15 February 2008) on Customs Bonded Warehouses].

In Cambodian customs practice, customs bonded warehouses allow importers, logistics operators, duty-free shop operators, and manufacturers to store imported goods under customs control with conditional suspension of import duties and taxes (`IM 7`, e.g., `CPC 7100`) until the goods are either cleared for domestic consumption (`IM 4`, e.g., `CPC 4071`), re-exported (`EX 3`, e.g., `CPC 3171`), or supplied to diplomatic missions/duty-free outlets.

== Structure of Box 49
Box 49 contains two sub-fields that work together to control warehouse inventory and storage time limits in ASYCUDA World:

=== Customs Bonded Warehouse Code
The #strong[Customs Bonded Warehouse Code] is the unique alphanumeric license code assigned by GDCE to a public, private, or special customs bonded warehouse, duty-free shop warehouse, or petroleum bonded tank facility (for example, `WHPP001`, `WHSHV005`, `DFSPNH01`).

=== Authorized Warehousing Period (Days)
The #strong[Authorized Warehousing Period (Days)] specifies the statutory or approved number of calendar days during which the consignment is authorized to remain in the customs bonded warehouse under duty suspension (for example, `90`, `180`, `365`, or up to `730` days depending on warehouse category and GDCE authorization).

== Operational Role in ASYCUDA World
+ #strong[Automated Bonded Inventory Ledger (`MODWH`):] When a warehousing entry (`IM 7`, `CPC 7100`) is registered with a valid #strong[Customs Bonded Warehouse Code], ASYCUDA World credits the declared packages, weight, and quantity into that specific warehouse's electronic stock ledger. When a subsequent ex-warehouse declaration (`CPC 4071` or `3171`) references the same warehouse code and previous `IM 7` declaration (Box 40), ASYCUDA World automatically deducts (writes off) the released stock.
+ #strong[Storage Expiry Tracking:] Entering the #strong[Authorized Warehousing Period (Days)] enables ASYCUDA World to calculate the exact warehouse maturity date from the registration date and alert customs officers if goods overstay their statutory storage period without an approved extension.

== Overview and Purpose
#strong[Box 53 (Office of Destination and Country)] is a regime-specific transit control block on the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system of the General Department of Customs and Excise of Cambodia (GDCE). Under #strong[Articles 26 to 28 of the Law on Customs (2007)] and #strong[Prakas No. 1447 MEF.BK], Box 53 identifies the final #strong[Customs Office of Destination (`ការិយាល័យគយគម្យដ្ឋាន`)] and its country where a #strong[Customs Transit movement (`IM 8` / `TR 8`, e.g., `CPC 8000`)] terminates and where the goods and transport unit must be presented intact for customs inspection and transit acquittal.

In Cambodia's customs transit operations---whether #strong[Inland National Transit] (such as moving sea containers under customs seal from Sihanoukville Autonomous Port `KHSHV` to an Inland Container Depot `ICD` or Special Economic Zone `SEZ` in Phnom Penh) or #strong[International Cross-Border Transit] (such as moving cargo from Vietnam through Bavet `KHBVT` across Cambodia to Poipet `KHPPT` at the Thai border)---Box 53 designates the exact customs branch that has jurisdiction to verify the customs seals affixed at departure (Box C) and close the transit regime in #strong[Box D (`Control by Office of Destination`)].

== Structure of Box 53
Box 53 is located in the bottom transit section of the SAD (adjacent to Box 50 Principal, Box 51 Intended Offices of Transit, Box 52 Guarantee, and Box D Control by Office of Destination) and contains three sub-fields:

=== Office of Destination Code
The #strong[Office of Destination Code] is the official 5-character alphanumeric GDCE customs office code (or regional ASEAN/ACTS customs office code) where the transit movement will terminate (for example, `KHPNH`, `KHPPN`, `KHPSEZ`, `KHPPT`, `KHBVT`, `KHSHV`).

=== Office of Destination Name
The #strong[Office of Destination Name] is the official registered name of the destination customs office, automatically populated by ASYCUDA World when the #strong[Office of Destination Code] is selected.

=== Country of Destination Office Code
The #strong[Country of Destination Office Code] is the 2-letter ISO 3166-1 alpha-2 country code of the territory in which the destination customs office is located (typically `"KH"` for national transit or border exit offices within Cambodia, or `"TH"` / `"VN"` / `"LA"` under regional ACTS cross-border transit).

== Operational Role in ASYCUDA World
+ #strong[Automated Electronic Transit Routing (`MODTRS`):] When a transit SAD (`IM 8` / `TR 8`) is dispatched at the Office of Departure (Box C), ASYCUDA World transmits an electronic expected-arrival message (`Transit Copy`) to the #strong[Office of Destination Code] declared in Box 53.
+ #strong[Jurisdictional Lock for Transit Acquittal:] Only customs officers logged in under the #strong[Office of Destination Code] specified in Box 53 (or authorized by an official route amendment) can record the arrival inspection and acquit the transit declaration in #strong[Box D (`Control by Office of Destination`)] to release the Transit Principal's guarantee (Box 52 / Box B).

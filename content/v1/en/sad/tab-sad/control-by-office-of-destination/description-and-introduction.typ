== Purpose and Scope
#strong[Box D (Control by Office of Destination)] on the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system is the #strong[official customs control, physical inspection endorsement, seal verification, transit acquittal, and cargo release authorization block] reserved exclusively for use by officers of the General Department of Customs and Excise of Cambodia (`GDCE`), in accordance with #strong[Prakas No. 1447 MEF.BK] and #strong[Articles 43--45 and 51--55 of the Law on Customs (2007)].

In #strong[ASYCUDA World] and on the printed SAD form, #strong[Box D] (corresponding to the combined #strong[Box D / Box I] official control area of the international SAD) performs a #strong[dual operational role]:

+ #strong[Customs Transit Control & Acquittal (`IM 8` / `TR 8`)]: Records the customs seals affixed, the `Transit Time Limit` set by the #strong[Office of Departure (Box C)], and the final arrival inspection, seal integrity check (`INTACT / CONFORM`), and transit acquittal stamp recorded by the #strong[Customs Office of Destination (Box 53)].
+ #strong[Import, Export & Warehousing Physical/Documentary Control (`IM 4`, `IM 5`, `IM 7`, `EX 1`, `EX 3`)]: Records the customs inspecting officer's documentary verification, X-ray scanner analysis, physical cargo examination findings (`Destination Control Result & Clearance Stamp`), export/transfer container seals, and final cargo release endorsement, synchronized with the #strong[Selectivity Control] tab (`tab-selectivity-control`).

#divider()

== Overview of the 5 Sub-Fields
=== Destination Control Result & Clearance Stamp
- #strong[Data Type]: Text (`text`)
- #strong[Function]: Records the official customs inspection outcome, seal verification status, and release or transit acquittal endorsement (e.g., `"CONFORM - SEALS INTACT - TRANSIT ACQUITTED"` or `"PHYSICAL INSPECTION CONFORM - RELEASE AUTHORIZED"`).

=== Number of Affixed Customs Seals
- #strong[Data Type]: Non-negative integer (`number`)
- #strong[Function]: Records the exact integer count of GDCE customs security seals (mechanical bolt seals or electronic tracking locks `E-Lock`) affixed to or verified on the containers/transport units.

=== Seals Identification Numbers
- #strong[Data Type]: Alphanumeric string (`text`)
- #strong[Function]: Records the unique serial numbers of all affixed or verified GDCE customs seals (e.g., `"GDCE-2026-088412, ELOCK-KH-0419"`).

=== Transit Time Limit
- #strong[Data Type]: Date/time string (`text`, format `DD/MM/YYYY` or `DD/MM/YYYY HH:MM`)
- #strong[Function]: Specifies the mandatory deadline date (and time) by which a customs transit consignment (`8000`) must arrive and be presented at the #strong[Customs Office of Destination (Box 53)].

=== Customs Inspecting Officer Name
- #strong[Data Type]: Text (`text`)
- #strong[Function]: Records the full name, rank/badge ID, or ASYCUDA World examiner identifier of the authorized customs officer who conducted the inspection and endorsed the control result.

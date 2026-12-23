The #strong[SAD - Selectivity Control] tab is the automated customs risk management, inspection routing, and officer audit-trail workspace in ASYCUDAWorld. Upon registration and validation of a Single Administrative Document (SAD), ASYCUDAWorld's #strong[Selectivity Engine] evaluates the declaration against national and local risk profiles maintained by the General Department of Customs and Excise (GDCE)---analyzing commodity HS codes (`Box 33`), country of origin/export (`Box 15`/`Box 34`), declared valuation ratios (`Box 42`/`Box 46`), importer compliance history (`Box 8` / #strong[Best Trader Incentive Group - BTIG] / #strong[Authorized Economic Operator - AEO]), customs broker compliance (`Box 14`), and random sampling parameters.

Based on this automated evaluation, the system assigns the declaration to one of four #strong[Selectivity Lanes (`Assigned Selectivity Lane Color`)]:

+ #strong[Green Lane (`GREEN`):] Immediate assessment and direct release without documentary or physical inspection prior to clearance.
+ #strong[Blue Lane (`BLUE`):] Immediate assessment and release at the border/port, with the declaration automatically queued for #strong[Post-Clearance Audit (`PCA`)] by the Department of Customs Audit.
+ #strong[Yellow Lane (`YELLOW`):] Documentary check required. The declaration is routed to a Customs Verification Officer to examine the electronic supporting documents in the #strong[Attached Document] and #strong[Scanned Document] tabs before assessment and release.
+ #strong[Red Lane (`RED`):] Documentary check and physical cargo inspection (and/or Non-Intrusive Inspection `NII` X-ray container scanning) required before release. Once documentary and physical inspections are satisfactorily completed (and any customs value or tariff reassessment is settled), the authorized officer records the inspection findings in the #strong[Selectivity Control Log & Findings Grid], enters the #strong[Re-routing Justification], and re-routes the declaration to #strong[Green] to authorize assessment and cargo exit.

#divider()

== Core Sub-Elements
=== Customs Office Code and Customs Office Name
The five-character UN/LOCODE customs office code (`KHPNH`, `KHKOS`, `KHPOP`, `KHMBA`, etc.) and official office name of the office of lodgement, synchronized from #strong[Box A].

=== Model of Declaration and General Regime
The declaration regime model (`IM`, `EX`, etc.) and single-digit general customs procedure code (`4` for Home Use, `1` for Outright Export, `7` for Customs Warehousing, etc.), synchronized from #strong[Box 1].

=== Registration Year, Registration Serial, Registration Number, and Registration Date
The system-generated official registration identifier (`Registration Year`, `Registration Serial` such as `C`, `Registration Number`, and `Registration Date` in `DD/MM/YYYY`) assigned by ASYCUDAWorld when the SAD is registered and selectivity is triggered.

=== Declarant Reference Year and Declarant Reference Number
The declarant's internal commercial file year (`YYYY`) and tracking reference number synchronized from #strong[Box 7].

=== Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, and Assessment Date
The system-generated customs duty assessment identifier (`Assessment Year`, `Assessment Serial` such as `A`, `Assessment Number`, `Post Entry Amendment Number`, and `Assessment Date` in `DD/MM/YYYY`) populated when the declaration is assessed (immediately for `GREEN`/`BLUE` lanes, or upon re-routing to `GREEN` after `YELLOW`/`RED` verification).

=== Number of Items
The system-calculated total count of goods items declared on the SAD (synchronized with #strong[Box 5]).

=== Re-routing Justification
Mandatory official remark entered by the authorized Customs Officer / Chief of Verification when manually re-routing a declaration from one selectivity lane to another (for example, re-routing `YELLOW → GREEN` after satisfactory documentary audit, `RED → GREEN` after clean physical/X-ray inspection, or escalating `YELLOW → RED` when documentary anomalies warrant physical examination).

=== Declarant Code and Declarant Name
The customs broker / declarant identification code and registered entity name synchronized from #strong[Box 14].

=== Assigned Selectivity Lane Color
The active customs risk management selectivity lane assigned to the declaration (`GREEN`, `BLUE`, `YELLOW`, or `RED`).

=== Selectivity Control Log & Findings Grid
The chronological audit log recording every selectivity rule triggered, the assigned examining officer/team, documentary review notes, X-ray / physical inspection findings, seal verification results, and timestamps of lane transitions (`Re-routing`).

Box 52 (#strong[52 - Guarantee]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system records the customs transit security and financial guarantee reference or type code required under Articles 27 and 41 of the Law on Customs (2007) to cover the suspended duties and taxes while goods move under a #strong[Customs Transit Regime (`IM 8` / `TR 8`)].

=== Sub-fields Overview
+ #strong[Transit Guarantee Type Code] (`text`):
  - The reference code or guarantee type identifier selected from the ASYCUDA World guarantee reference table (e.g., `1` / `CG` for Comprehensive / Multiple-Journey Bank Guarantee, `2` / `IG` for Individual / Single-Journey Bank Guarantee, `3` / `CD` for Cash Deposit Security, `0` / `GW` for Guarantee Waiver / Customs Escort, or a specific registered transit bond account number).

=== Purpose and Operational Role
- #strong[Protection of State Revenue During Transit:] Because goods moving under Customs Transit (`IM 8` / `TR 8`) travel across Cambodia with customs duties and taxes suspended (`MP = "0"` in Box 47), Box 52 ensures that a legally enforceable financial security or physical control measure (such as a bank guarantee, cash deposit, or customs escort / e-Seal) is in place to cover the full fiscal liability if the goods fail to reach the #strong[Office of Destination] (Box 53).
- #strong[Automated Guarantee Encumbrance & Acquittal:] Links directly to #strong[Box B (`B - Accounting Details`)] (`Guarantee Amount (KHR)` and `Guarantee Date`) at the time of departure, and is released/re-credited only after the Office of Destination records satisfactory arrival and intact seal verification in #strong[Box D (`D - Control by Office of Destination`)].

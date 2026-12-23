== Overview
The #strong[SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)] section in the #strong[Containers Tab (`tab-containers`)] of ASYCUDA World captures the complete unit-level inventory of all shipping containers carrying the goods declared in a Single Administrative Document (SAD). Whenever #strong[SAD Box 19 (`Containerized Indicator`)] is set to #strong[`1` (Containerized)], ASYCUDA World activates the #strong[Containers Tab] and requires the declarant to enter each container's ISO 6346 identification number, size/type code, FCL/LCL load status, allocated item number, package count and type, empty tare weight, and total gross weight.

== Core Operational and Customs Control Functions
+ #strong[Electronic Cargo Manifest (`e-Manifest`) & Bill of Lading Reconciliation:] Automatically cross-checks the declared container numbers, package quantities, and gross weights against the electronic sea/river/dry-port manifest lodged by the shipping line or freight forwarder at ports such as #strong[Sihanoukville Autonomous Port (`KHKOS` / `KHSHV`)], #strong[Phnom Penh Autonomous Port (`KHPAP`)], and inland dry ports (`KHPNH`).
+ #strong[Automated Calculation of Container Scanning Fees (`SCF`):] Supplies the exact count and ISO size (`20'` vs. `40'`/`45'`) of containers to the ASYCUDA World taxation engine so that the #strong[Container Scanning Fee (`SCF`)] under #strong[Prakas No. 452 MEF.GDCE] is automatically assessed in the #strong[Declaration Global Taxes Grid] of the Assessment Notice.
+ #strong[Non-Intrusive Inspection (NII / X-Ray Scanner) & Physical Inspection Targeting:] Enables the GDCE Risk Management and Selectivity engine to select specific containers for X-ray scanning or physical examination at the customs inspection yard.
+ #strong[Automated Terminal Gate-Out / Exit Note Control:] Generates the container-specific release list required by port terminal operators and customs gate officers to issue the #strong[Customs Exit Note (Delivery Order / Gate Pass)].

#divider()

== Sub-Fields and Placeholders Covered in This Section
=== 1. Declaration & Assessment Identification Header (Auto-Populated)
- #strong[Customs Office Code] & #strong[Customs Office Name]: The customs office of declaration lodgement (from SAD Box A).
- #strong[Model of Declaration] & #strong[General Regime]: The declaration regime model (`IM`, `EX`, etc.) and 1-digit procedure code (`4`, `1`, `5`, `7`, `8`) from SAD Box 1.
- #strong[Registration Year], #strong[Registration Serial], #strong[Registration Number], & #strong[Registration Date]: Official SAD registration reference (`C-Number` and date).
- #strong[Declarant Reference Year] & #strong[Declarant Reference Number]: Declarant's commercial tracking reference from SAD Box 7.
- #strong[Assessment Year], #strong[Assessment Serial], #strong[Assessment Number], #strong[Post Entry Amendment Number], & #strong[Assessment Date]: Official tax assessment reference (`A-Number`, post-entry sequence, and date).
- #strong[Number of Items]: Total commodity items declared in SAD Box 5.
- #strong[Declarant Code] & #strong[Declarant Name]: Licensed customs broker/declarant ID and legal name from SAD Box 14.

=== 2. Container Entry Fields & Declared Containers Grid
- #strong[Item Number]: The specific SAD commodity item line (`1`, `2`, …) loaded inside the container (or `0` when a single container consolidates multiple declared items).
- #strong[Container Identification Number]: The standard 11-character ISO 6346 container number (`4 uppercase letters + 6 digits + 1 check digit`, e.g., `MSKU4589123`).
- #strong[Number of Packages in Container]: Integer count of packages loaded inside this container.
- #strong[Package Type Code]: UN/ECE Recommendation 21 package type code (`CT`, `PK`, `PL`, `BG`, `DR`, etc.).
- #strong[Container Size & Type Code]: ISO container size and equipment type code (`20GP`/`22G1`, `40GP`/`42G1`, `40HC`/`45G1`, `40RF`/`45R1`, etc.).
- #strong[Container Load Indicator (FCL/LCL)]: Indicates whether the container is a Full Container Load (`FCL` / `1/1`) or Less than Container Load (`LCL` / `1/2`, etc.).
- #strong[Container Cargo Description]: Brief commercial summary of the goods stuffed inside the container.
- #strong[Container Tare Weight (kg)]: Empty weight of the container shell in kilograms (`Tare Weight`).
- #strong[Container Gross Weight (kg)]: Combined weight of the empty container (`Tare Weight`) plus the gross weight of the cargo loaded inside in kilograms.
- #strong[Declared Containers Grid]: Summary table listing all container records attached to the SAD.

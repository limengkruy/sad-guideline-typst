This document specifies the data entry methods, formatting standards, and automated ASYCUDA World validation checks for every field in the #strong[SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)] section.

#divider()

== 1. Declaration & Assessment Header Fields (Read-Only / Auto-Populated)
=== Customs Office Code
- #strong[Format:] 5-to-7 character alphanumeric code (e.g., `KHKOS`, `KHPNH`, `KHPAP`).
- #strong[Validation:] Auto-populated from #strong[SAD Box A].

=== Customs Office Name
- #strong[Format:] Text string (e.g., `Sihanoukville Autonomous Port Customs Branch`).
- #strong[Validation:] Auto-populated from the GDCE office directory.

=== Model of Declaration
- #strong[Format:] 2-to-3 uppercase letters (`IM`, `EX`).
- #strong[Validation:] Auto-populated from #strong[SAD Box 1 (Sub-box 1)].

=== General Regime
- #strong[Format:] 1 numeric digit (`4`, `1`, `5`, `7`, `8`).
- #strong[Validation:] Auto-populated from #strong[SAD Box 1 (Sub-box 2)].

=== Registration Year
- #strong[Format:] 4-digit integer (`YYYY`, e.g., `2026`).
- #strong[Validation:] System-generated upon SAD registration.

=== Registration Serial
- #strong[Format:] Single uppercase letter (`C`).
- #strong[Validation:] System-generated upon SAD registration.

=== Registration Number
- #strong[Format:] Positive integer (e.g., `45812`).
- #strong[Validation:] System-generated sequential `C-Number`.

=== Registration Date
- #strong[Format:] `DD/MM/YYYY` (e.g., `15/10/2026`).
- #strong[Validation:] System-generated upon SAD registration.

=== Declarant Reference Year
- #strong[Format:] 4-digit integer (`YYYY`, e.g., `2026`).
- #strong[Validation:] Auto-populated from #strong[SAD Box 7].

=== Declarant Reference Number
- #strong[Format:] Alphanumeric string (e.g., `IMP-KOS-2026-0842`).
- #strong[Validation:] Auto-populated from #strong[SAD Box 7].

=== Assessment Year
- #strong[Format:] 4-digit integer (`YYYY`, e.g., `2026`).
- #strong[Validation:] System-generated upon SAD assessment.

=== Assessment Serial
- #strong[Format:] Single uppercase letter (`A`).
- #strong[Validation:] System-generated upon SAD assessment.

=== Assessment Number
- #strong[Format:] Positive integer (e.g., `45790`).
- #strong[Validation:] System-generated sequential `A-Number`.

=== Post Entry Amendment Number
- #strong[Format:] Non-negative integer (`0`, `1`, `2`, …).
- #strong[Validation:] System-generated (`0` for original assessment).

=== Assessment Date
- #strong[Format:] `DD/MM/YYYY` (e.g., `15/10/2026`).
- #strong[Validation:] System-generated upon SAD assessment.

=== Number of Items
- #strong[Format:] Positive integer (`>= 1`).
- #strong[Validation:] Auto-populated from #strong[SAD Box 5].

=== Declarant Code
- #strong[Format:] Alphanumeric broker ID (e.g., `CB-0142`).
- #strong[Validation:] Auto-populated from #strong[SAD Box 14].

=== Declarant Name
- #strong[Format:] Registered broker/declarant legal name.
- #strong[Validation:] Auto-populated from #strong[SAD Box 14].

#divider()

== 2. Container Data Entry Fields & Grid Validation
=== Item Number
- #strong[How to Fill:] Enter the integer item number (`1` up to #strong[Number of Items]) corresponding to the commodity item in #strong[SAD Box 32] loaded in this container. If multiple SAD items are consolidated inside the same container, enter `0` (shared across items) or create separate container allocation rows per item according to the manifest structure.
- #strong[Validation Rule:] Must be an integer between `0` and #strong[Number of Items].

=== Container Identification Number
- #strong[How to Fill:] Enter the 11-character #strong[ISO 6346] container number in uppercase without spaces, hyphens, or slashes (e.g., `MSKU4589123`, `CMAU7612340`, `OOLU8891205`).
  - #strong[Characters 1--3:] 3-letter BIC Owner Prefix (e.g., `MSK`, `CMA`, `OOL`, `COS`).
  - #strong[Character 4:] Equipment Category Identifier (`U` for freight containers, `J` for detachable equipment, `Z` for trailers/chassis).
  - #strong[Characters 5--10:] 6-digit registration serial number (pad with leading zeros if needed).
  - #strong[Character 11:] 1-digit ISO 6346 Modulo-11 check digit.
- #strong[Validation Rule:] ASYCUDA World validates the 11-character pattern (`^[A-Z]{4}[0-9]{7}$`), runs the ISO 6346 Modulo-11 check-digit algorithm (issuing a warning or error if the check digit is invalid), and cross-checks the container number against the electronic Bill of Lading (`e-Manifest`).

=== Number of Packages in Container
- #strong[How to Fill:] Enter the exact whole number (integer `> 0`) of outer packages loaded in this container.
- #strong[Validation Rule:] Must be a positive integer. The sum of #strong[Number of Packages in Container] across all containers must equal #strong[SAD Box 6 (`Total Packages`)].

=== Package Type Code
- #strong[How to Fill:] Select the 2-character UN/ECE Recommendation 21 package code from the dropdown list (e.g., `CT` = Carton, `PK` = Package, `PL` = Pallet, `BG` = Bag, `DR` = Drum, `CR` = Crate).
- #strong[Validation Rule:] Must match a valid UN/ECE Rec 21 package code in the ASYCUDA World reference table and correspond to the package type declared in #strong[SAD Box 31].

=== Container Size & Type Code
- #strong[How to Fill:] Select the container size and type code from the dropdown list (e.g., `20GP` / `22G1` for 20-foot standard dry container; `40GP` / `42G1` for 40-foot standard dry container; `40HC` / `45G1` for 40-foot High Cube; `40RF` / `45R1` for 40-foot Refrigerated Reefer).
- #strong[Validation Rule:] Must exist in the ASYCUDA World ISO container type reference table. Directly determines the #strong[Container Scanning Fee (`SCF`)] rate (`20'` vs. `40'`/`45'`).

=== Container Load Indicator (FCL/LCL)
- #strong[How to Fill:] Select the loading status indicator from the dropdown list (e.g., `FCL` for Full Container Load --- single consignee; `LCL` for Less than Container Load --- consolidated cargo; or ASYCUDA fractional status codes `1/1`, `1/2`).
- #strong[Validation Rule:] Must match a valid load status indicator.

=== Container Cargo Description
- #strong[How to Fill:] Enter a concise commercial description of the goods loaded inside this container (up to 50--100 characters, e.g., `GLAZED PORCELAIN FLOOR TILES`, `FRESH MANGOES IN VENTILATED CARTONS`).
- #strong[Validation Rule:] Must be non-empty text consistent with #strong[SAD Box 31].

=== Container Tare Weight (kg)
- #strong[How to Fill:] Enter the empty container tare weight in kilograms (`kg`, e.g., `2250` for a 20GP container, `3750` for a 40GP container, `3900` for a 40HC container, `4480` for a 40RF reefer container).
- #strong[Validation Rule:] Numeric value `> 0` (typically between `1,800 kg` and `5,500 kg` depending on ISO container size/type).

=== Container Gross Weight (kg)
- #strong[How to Fill:] Enter the total gross weight in kilograms (`kg`) of the container plus its loaded cargo (`Tare Weight + Cargo Gross Mass`, or cargo gross mass as specified on the B/L and VGM certificate).
- #strong[Validation Rule:] Must be a positive number greater than #strong[Container Tare Weight (kg)] (`gross-weight > empty-weight`) and within the container's maximum permissible payload (`CSC Gross Max`).

=== Declared Containers Grid
- #strong[How to Fill:] After completing the fields for a container, click #strong[Add] (or upload via XML/Excel template) to append the record to the #strong[Declared Containers Grid] (`container-list`).
- #strong[Validation Rule:] Contains the array of all container objects (`item-number`, `container-no`, `numbers-of-packages`, `package-type`, `container-type`, `empty-full-indicator`, `goods`, `empty-weight`, `gross-weight`).

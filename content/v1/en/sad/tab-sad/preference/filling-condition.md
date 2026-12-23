## Mandatory vs. Conditional Status

Completing **Box 36 (Tariff Preference)** depends on whether the importer or exporter claims preferential tariff treatment for the declared item line:

| Declaration Scenario | Box 36 Status | Required Entry |
| :--- | :--- | :--- |
| **Import Claiming FTA Preferential Tariff Rate** | **Mandatory** | Enter the exact FTA agreement code (e.g., `ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`, `AKFTA`, `AJCEP`, `AIFTA`, `AANZFTA`, `AHKFTA`) supported by a valid Certificate of Origin (C/O) or Origin Declaration. |
| **Import Under Standard MFN Tariff Rate (No FTA Claim)** | **Leave Blank** | Leave empty (`""`) so ASYCUDA World applies the standard Most-Favored-Nation (MFN) customs duty rate. |
| **Import Under National Statutory / QIP Exemption (No FTA Claim)** | **Leave Blank** | Leave empty (`""`) unless an FTA rate is simultaneously claimed; national duty exemptions (such as Qualified Investment Project master list relief) are controlled via the 3-digit code in **Box 37 (Customs Procedure)**. |
| **Export Declarations (`EX` in Box 1)** | **Optional / Conditional** | Leave empty (`""`) for standard exports, or enter the applicable preference scheme code (e.g., `DFQF`, `GSP`, or regional FTA code) only when explicitly required by GDCE export statistical directives. |
| **Customs Transit (`TR` in Box 1) or Warehousing (`7100` in Box 37)** | **Leave Blank / Conditional** | Normally left empty (`""`) unless an origin preference code is pre-recorded for subsequent clearance from a bonded warehouse (`4071`). |

---

## Field-Specific Conditions

### Tariff Preference Code

1. **Valid Proof of Origin Required at Clearance**: A preferential tariff code may only be entered in `Tariff Preference Code` if the importer holds a valid, authentic, and unexpired **Certificate of Origin (C/O)** (either paper original or electronic C/O transmitted via the Cambodia National Single Window / ASEAN Single Window) or a valid **Declaration of Origin** issued by an Approved/Certified Exporter at the time of lodging the SAD.
2. **Retroactive Claim / Duty Deposit Cases**: If the Certificate of Origin is not yet available at the time of import clearance and the importer either pays standard MFN duty or posts a customs guarantee pending retroactive C/O presentation, follow GDCE procedural rules on provisional declaration or post-clearance refund rather than claiming an unsubstantiated preference code without supporting documentation in **Box 44**.
3. **Line-by-Line Independence**: Because **Box 36** is an item-level box, a single SAD may contain items claiming preferential rates (e.g., Item 1 with `ACFTA`) alongside items paying standard MFN rates (e.g., Item 2 with `""`).

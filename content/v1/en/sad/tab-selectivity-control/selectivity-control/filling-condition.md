The **SAD - Selectivity Control** tab is primarily a **system-generated and customs-officer-controlled** workspace. Customs declarants and brokers view this tab to check the **Assigned Selectivity Lane Color**, inspection instructions, and officer query/release status, while authorized GDCE officers complete **Re-routing Justification** and **Selectivity Control Log & Findings Grid** during clearance operations.

---

## Summary Condition Matrix

| Sub-Element | Declarant / Customs Broker Role | Customs Officer / Risk Management Role | System Behavior |
| :--- | :--- | :--- | :--- |
| **Customs Office Code, Customs Office Name, Model of Declaration, General Regime** | **Read-Only** | **Read-Only** | Auto-populated from Box A & Box 1 |
| **Registration Year, Registration Serial, Registration Number, Registration Date** | **Read-Only** | **Read-Only** | System-generated upon SAD Registration |
| **Declarant Reference Year, Declarant Reference Number** | **Read-Only** | **Read-Only** | Synchronized from Box 7 |
| **Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, Assessment Date** | **Read-Only** | **Read-Only** | System-generated upon Assessment (`A` number) |
| **Number of Items, Declarant Code, Declarant Name** | **Read-Only** | **Read-Only** | Synchronized from Box 5 & Box 14 |
| **Assigned Selectivity Lane Color** | **Read-Only** (View assigned lane) | **Conditional** - Updated via authorized Re-routing action | Initially assigned by ASYCUDAWorld Selectivity Engine upon Registration |
| **Re-routing Justification** | **Read-Only** | **Mandatory when Re-routing** (`YELLOW → GREEN`, `RED → GREEN`, `YELLOW → RED`, etc.) | Blank if no re-routing occurs (`GREEN` / `BLUE` direct release) |
| **Selectivity Control Log & Findings Grid** | **Read-Only** (View inspection status & officer notes) | **Mandatory for `YELLOW` and `RED` lanes** - Officer must record documentary/physical inspection findings before release | Automatically logs initial selectivity rule triggers and subsequent officer actions |

---

## Detailed Condition Rules by Selectivity Lane

### 1. Green Lane (`GREEN`) and Blue Lane (`BLUE`)
- **Initial Assignment:** Assigned automatically upon registration when no high/medium risk criteria are triggered (frequently applicable to **Best Trader Incentive Group - BTIG** and **Authorized Economic Operator - AEO** members, or low-risk outright exports).
- **Assessment & Release:** ASYCUDAWorld immediately generates the **Assessment Number (`A`)** and **Assessment Date** without requiring **Re-routing Justification** (unless a supervisory customs officer manually intervenes based on intelligence).
- For **Blue Lane (`BLUE`)**, the declaration is released at the port/border on the same footing as Green Lane, but is automatically flagged in the **Selectivity Control Log & Findings Grid** for subsequent review by the Post-Clearance Audit (`PCA`) unit.

### 2. Yellow Lane (`YELLOW` - Documentary Verification)
- **Initial Assignment:** Assigned when documentary verification is required (e.g., preferential Certificate of Origin verification, valuation benchmark check, QIP Master List / NSW permit verification).
- **Officer Action Required:** The assigned Customs Verification Officer reviews the SAD alongside the **Attached Document**, **Scanned Document**, and **ASW Scanned Document** tabs.
- **Re-routing Condition:**
  - If all documents and declared values/classifications are compliant (or after any required amendment/reassessment is completed), the officer records the verification result in **Selectivity Control Log & Findings Grid**, enters the **Re-routing Justification** (e.g., `DOCUMENTARY CHECK CONFORM - E-FORM D AND INVOICE VERIFIED`), and re-routes the declaration from `YELLOW` to `GREEN` to generate the Assessment Notice.
  - If documentary discrepancies raise suspicion of misdeclaration or contraband, the officer enters the justification in **Re-routing Justification** and escalates the lane from `YELLOW` to `RED`.

### 3. Red Lane (`RED` - Physical Inspection / NII X-Ray Scanning)
- **Initial Assignment:** Assigned when high-risk profiles or random physical sampling rules are triggered.
- **Officer Action Required:** The Customs Inspection Team conducts a physical cargo examination and/or Non-Intrusive Inspection (`NII` X-ray scanner check) and compares the physical goods against the SAD, Packing List, and Container Seal numbers.
- **Re-routing Condition:** The examining officer must enter the detailed physical inspection report and X-ray scan reference in **Selectivity Control Log & Findings Grid** and complete **Re-routing Justification** before re-routing the declaration from `RED` to `GREEN` for final assessment and release.

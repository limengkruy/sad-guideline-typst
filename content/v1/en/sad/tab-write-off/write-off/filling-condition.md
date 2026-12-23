General Rule

The SAD - Write Off ( ការកាត់កង (Write Off) ) section is mandatory (system-triggered and validated) whenever any item in the SAD claims a tax/duty exemption , tariff quota , or regulatory import/export license/permit that is subject to quantity or value balance control in ASYCUDA World or the Cambodia National Single Window ( CNSW ) . Specifically, the Write Off tab is activated when: 1. The declaration claims Qualified Investment Project ( QIP ) duty/VAT relief using a Council for the Development of Cambodia ( CDC ) Master List (linked in SAD Box 37 , Box 39 , or Box 44 ). 2. The declaration attaches a CNSW Electronic Permit / License (e.g., MOC, MAFF, MoH, MME, MoE, or TRC permit) in the Attached Documents Tab ( tab-attached-document ) / SAD Box 44 . 3. The declaration claims a Duty-Free Diplomatic, Humanitarian Aid, or Government Project Exemption ( MEF / GDCE Customs Exemption Letter ) . 4. The declaration discharges a Bonded Warehouse ( IM 7 -> IM 4 / EX 3 ) or Temporary Admission ( IM 5 -> EX 3 ) previous document referenced in SAD Box 40 .

If the SAD is a standard commercial import ( IM 4 , CPC 4000 000 ) of unrestricted goods with no quota, exemption, or controlled license, the Quota & Exemption Write-Off Grid remains empty.

Field-by-Field Filling Conditions

-

  - Field Title (EN): Customs Office Code
  - Condition: System Auto-Populated
  - Operational Rule: Populated automatically from SAD Box A .

-

  - Field Title (EN): Customs Office Name
  - Condition: System Auto-Populated
  - Operational Rule: Populated automatically from the GDCE office reference table.

-

  - Field Title (EN): Model of Declaration
  - Condition: System Auto-Populated
  - Operational Rule: Populated automatically from SAD Box 1 (Sub-box 1) .

-

  - Field Title (EN): General Regime
  - Condition: System Auto-Populated
  - Operational Rule: Populated automatically from SAD Box 1 (Sub-box 2) .

-

  - Field Title (EN): Registration Year
  - Condition: System-Generated
  - Operational Rule: Populated upon official SAD registration ( YYYY ).

-

  - Field Title (EN): Registration Serial
  - Condition: System-Generated
  - Operational Rule: Populated with C upon official SAD registration.

-

  - Field Title (EN): Registration Number
  - Condition: System-Generated
  - Operational Rule: Sequential registration number ( C-Number ) assigned by the server.

-

  - Field Title (EN): Registration Date
  - Condition: System-Generated
  - Operational Rule: Server date ( DD/MM/YYYY ) of SAD registration.

-

  - Field Title (EN): Declarant Reference Year
  - Condition: System Auto-Populated
  - Operational Rule: Populated from SAD Box 7 .

-

  - Field Title (EN): Declarant Reference Number
  - Condition: System Auto-Populated
  - Operational Rule: Populated from SAD Box 7 .

-

  - Field Title (EN): Assessment Year
  - Condition: System-Generated
  - Operational Rule: Populated upon tax assessment ( YYYY ).

-

  - Field Title (EN): Assessment Serial
  - Condition: System-Generated
  - Operational Rule: Populated with A upon tax assessment.

-

  - Field Title (EN): Assessment Number
  - Condition: System-Generated
  - Operational Rule: Sequential assessment number ( A-Number ) assigned upon liquidation.

-

  - Field Title (EN): Post Entry Amendment Number
  - Condition: System-Generated
  - Operational Rule: Defaults to 0 (increments to 1 , 2 , ... for Post-Entry amendments).

-

  - Field Title (EN): Assessment Date
  - Condition: System-Generated
  - Operational Rule: Server date ( DD/MM/YYYY ) of tax assessment.

-

  - Field Title (EN): Number of Items
  - Condition: System-Calculated
  - Operational Rule: Populated from SAD Box 5 .

-

  - Field Title (EN): Declarant Code
  - Condition: System Auto-Populated
  - Operational Rule: Populated from SAD Box 14 .

-

  - Field Title (EN): Declarant Name
  - Condition: System Auto-Populated
  - Operational Rule: Populated from SAD Box 14 .

-

  - Field Title (EN): Quota & Exemption Write-Off Grid
  - Condition: Conditional (Mandatory when quota, QIP Master List, or CNSW permit applies)
  - Operational Rule: Automatically populated and validated when a controllable document/quota reference is entered in SAD Box 39 , Box 40 , or Box 44 / Attached Documents Tab .

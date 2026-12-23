This document explains how ASYCUDA World populates and validates the SAD - Write Off ( ការកាត់កង (Write Off) ) section and how declarants verify quota and permit deductions prior to SAD registration and assessment.

+ Declaration & Assessment Identification Header Fields

Customs Office Code

- Format: 5-to-7 character alphanumeric code (e.g., KHKOS , KHPNH , KHPNH01 ).
- Validation: Auto-populated from SAD Box A .

Customs Office Name

- Format: Text string (e.g., Phnom Penh Dry Port Customs and Excise Branch ).
- Validation: Auto-populated from the GDCE customs office directory.

Model of Declaration

- Format: 2-to-3 uppercase letters ( IM , EX ).
- Validation: Auto-populated from SAD Box 1 (Sub-box 1) .

General Regime

- Format: 1 numeric digit ( 4 , 1 , 5 , 7 , 8 ).
- Validation: Auto-populated from SAD Box 1 (Sub-box 2) .

Registration Year

- Format: 4-digit integer ( YYYY , e.g., 2026 ).
- Validation: System-generated upon SAD registration.

Registration Serial

- Format: Single uppercase letter ( C ).
- Validation: System-generated upon SAD registration.

Registration Number

- Format: Positive integer (e.g., 61204 ).
- Validation: System-generated sequential C-Number .

Registration Date

- Format: DD/MM/YYYY (e.g., 22/11/2026 ).
- Validation: System-generated upon SAD registration.

Declarant Reference Year

- Format: 4-digit integer ( YYYY , e.g., 2026 ).
- Validation: Auto-populated from SAD Box 7 .

Declarant Reference Number

- Format: Alphanumeric string (e.g., QIP-IMP-2026-1190 ).
- Validation: Auto-populated from SAD Box 7 .

Assessment Year

- Format: 4-digit integer ( YYYY , e.g., 2026 ).
- Validation: System-generated upon SAD assessment.

Assessment Serial

- Format: Single uppercase letter ( A ).
- Validation: System-generated upon SAD assessment.

Assessment Number

- Format: Positive integer (e.g., 61188 ).
- Validation: System-generated sequential A-Number .

Post Entry Amendment Number

- Format: Non-negative integer ( 0 , 1 , 2 , …).
- Validation: System-generated ( 0 for original assessment).

Assessment Date

- Format: DD/MM/YYYY (e.g., 22/11/2026 ).
- Validation: System-generated upon SAD assessment.

Number of Items

- Format: Positive integer ( \>= 1 ).
- Validation: Auto-populated from SAD Box 5 .

Declarant Code

- Format: Alphanumeric broker ID (e.g., CB-0215 ).
- Validation: Auto-populated from SAD Box 14 .

Declarant Name

- Format: Registered broker/declarant legal name.
- Validation: Auto-populated from SAD Box 14 .

#block[
#set enum(numbering: "1.", start: 2)
+ Quota & Exemption Write-Off Grid
]

Quota & Exemption Write-Off Grid

- How It Is Populated: When the declarant enters a CDC/QIP Master List Reference , CNSW Permit Number , or Quota Code in SAD Box 39 ( Quota ) or Box 44 / Attached Documents Tab ( tab-attached-document ) , ASYCUDA World queries the Master List / CNSW database and populates a write-off row in the Quota & Exemption Write-Off Grid ( write-off-list ) for each matching commodity item.
- Structure of Each Write-Off Row ( type: "list" ):
- item-number : SAD item sequence number ( 1 , 2 , …) from Box 32
- document-type-code : Permit or exemption code (e.g., QIP-ML , CNSW-PRM , MEF-EXM , QUOTA-TRQ )
- authorization-reference : Official Master List or Permit reference number (e.g., CDC-ML-2026-00841-L01 )
- hs-code : 8-digit AHTN tariff code from Box 33
- unit-of-measure : Quota measurement unit ( KGM , MTR , U , LTR , USD )
- initial-approved-quantity : Total quantity/value originally approved on the Master List or Permit
- previously-written-off-quantity : Cumulative quantity/value already deducted by prior SADs
- current-sad-write-off-quantity : Quantity/value deducted by the current SAD item
- remaining-balance-quantity : Remaining available quota balance after the current SAD deduction
- write-off-status : Status indicator ( WRITTEN-OFF , PARTIAL-REMAINING , EXHAUSTED )
- Mathematical Validation Formula: $ upright("Remaining Balance") = upright("Initial Approved Quantity") - upright("Previously Written-Off Quantity") - upright("Current SAD Write-Off Quantity") gt.eq 0 $ If $upright("Remaining Balance") < 0$, ASYCUDA World blocks registration/assessment with an "Insufficient Quota / Master List Balance" error.

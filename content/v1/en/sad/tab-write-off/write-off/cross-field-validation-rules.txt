ASYCUDA World and the Cambodia National Single Window ( CNSW ) enforce strict cross-field and cross-tab validation rules between the SAD - Write Off ( ការកាត់កង (Write Off) ) section and the rest of the declaration:

1. Cross-Tab Validation with Main SAD Boxes

-

  - Rule ID: WO-CF-01
  - Cross-Checked Fields: Quota & Exemption Write-Off Grid vs. SAD Box 37 ( Procedure Code / National Extended Code)
  - Validation Logic: Whenever a tax-exempt National Extended Procedure Code (such as 001 for QIP inputs/equipment, 002 for diplomatic exemptions, or 005 for government aid projects) is declared in SAD Box 37 , a valid corresponding authorization row MUST exist in the Quota & Exemption Write-Off Grid with a non-negative remaining balance.

-

  - Rule ID: WO-CF-02
  - Cross-Checked Fields: Quota & Exemption Write-Off Grid ( hs-code ) vs. SAD Box 33 ( Commodity Code / HS Code )
  - Validation Logic: The 8-digit AHTN HS Code on the written-off QIP Master List line or CNSW Permit must match the HS Code declared for that item in SAD Box 33 .

-

  - Rule ID: WO-CF-03
  - Cross-Checked Fields: Quota & Exemption Write-Off Grid ( current-sad-write-off-quantity & unit-of-measure ) vs. SAD Box 38 ( Net Mass ) & Box 41 ( Supplementary Units )
  - Validation Logic: - If the Master List / Permit is denominated in kilograms ( KGM ), current-sad-write-off-quantity must equal SAD Box 38 ( Net Mass (Kg) ) . - If the Master List / Permit is denominated in supplementary units ( U , MTR , SQM , LTR ), current-sad-write-off-quantity must equal the quantity in SAD Box 41 ( Supplementary Units ) .

-

  - Rule ID: WO-CF-04
  - Cross-Checked Fields: Quota & Exemption Write-Off Grid ( authorization-reference ) vs. SAD Box 44 / Attached Documents Tab ( tab-attached-document )
  - Validation Logic: Every authorization-reference written off in the Quota & Exemption Write-Off Grid must match the document reference number declared for that item in the Attached Documents Tab ( tab-attached-document ) and/or SAD Box 39 ( Quota ) .

-

  - Rule ID: WO-CF-05
  - Cross-Checked Fields: Importer TIN ( SAD Box 8 ) vs. Master List / Permit Holder TIN
  - Validation Logic: The Taxpayer Identification Number ( TIN ) of the importer in SAD Box 8 (or exporter in Box 2 ) must be identical to the beneficiary TIN registered on the CDC/QIP Master List or CNSW Permit.

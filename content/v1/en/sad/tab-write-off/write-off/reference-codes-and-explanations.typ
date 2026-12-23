+ Common Quota, Master List & Permit Document Codes ( Quota & Exemption Write-Off Grid )

-

- Document Code: QIP-ML

- Authorization Type: Qualified Investment Project ( QIP ) Master List

- Issuing Authority: Council for the Development of Cambodia ( CDC ) & GDCE

- Write-Off Rule (Single vs. Multi-Shipment): Multi-Shipment (Annual / Project Quota): Deducted progressively across multiple SADs throughout the validity year until the approved line balance reaches 0 or expires.

-

- Document Code: CNSW-MOC

- Authorization Type: MOC Import/Export License (e.g., Controlled Goods, Kimberley Process)

- Issuing Authority: Ministry of Commerce ( MOC ) via CNSW

- Write-Off Rule (Single vs. Multi-Shipment): Single-Use or Partial-Shipment: Deducted automatically via CNSW-ASYCUDA integration.

-

- Document Code: CNSW-MAFF

- Authorization Type: SPS / Veterinary / Phytosanitary Import/Export Permit

- Issuing Authority: Ministry of Agriculture, Forestry and Fisheries ( MAFF ) via CNSW

- Write-Off Rule (Single vs. Multi-Shipment): Single-Shipment (typically): Full consignment quantity is written off upon SAD registration/assessment.

-

- Document Code: CNSW-MOH

- Authorization Type: Pharmaceutical, Medical Device, or Cosmetics Import Permit

- Issuing Authority: Ministry of Health ( MoH ) via CNSW

- Write-Off Rule (Single vs. Multi-Shipment): Single-Use or Multi-Shipment: Deducted by product line ( HS Code + registered product item).

-

- Document Code: CNSW-MME

- Authorization Type: Petroleum, Gas, or Mineral Import/Export License Quota

- Issuing Authority: Ministry of Mines and Energy ( MME ) via CNSW

- Write-Off Rule (Single vs. Multi-Shipment): Multi-Shipment (Annual/Quarterly Quota): Deducted in metric tons ( TNE / KGM ) or liters ( LTR ).

-

- Document Code: CNSW-TRC

- Authorization Type: Telecommunications & Radio Equipment Import Permit

- Issuing Authority: Telecommunication Regulator of Cambodia ( TRC ) via CNSW

- Write-Off Rule (Single vs. Multi-Shipment): Single-Shipment: Deducted by unit count ( U ).

-

- Document Code: MEF-EXM

- Authorization Type: Special Duty/Tax Exemption Authorization (Diplomatic / Aid / Project)

- Issuing Authority: Ministry of Economy and Finance ( MEF ) / GDCE

- Write-Off Rule (Single vs. Multi-Shipment): Single-Use or Project Quota: Deducted according to the approved exemption schedule.

#block[
#set enum(numbering: "1.", start: 2)
+ Standard Units of Measure ( unit-of-measure ) Used in Quota Write-Offs
]

-

- Unit Code: KGM

- Description: Kilograms (Net Mass)

- Corresponding SAD Box: SAD Box 38 ( Net Mass (Kg) )

-

- Unit Code: TNE

- Description: Metric Tons ( 1,000 KGM )

- Corresponding SAD Box: SAD Box 38 / Box 41

-

- Unit Code: U / PCE

- Description: Number of Units / Pieces (Machinery, Vehicles, Electronics)

- Corresponding SAD Box: SAD Box 41 ( Supplementary Units )

-

- Unit Code: MTR

- Description: Linear Meters (Textiles, Pipes, Cables)

- Corresponding SAD Box: SAD Box 41 ( Supplementary Units )

-

- Unit Code: MTK / SQM

- Description: Square Meters (Fabrics, Tiles, Glass, Leather)

- Corresponding SAD Box: SAD Box 41 ( Supplementary Units )

-

- Unit Code: LTR

- Description: Liters (Beverages, Petroleum, Liquid Chemicals)

- Corresponding SAD Box: SAD Box 41 ( Supplementary Units )

-

- Unit Code: USD

- Description: United States Dollars (Value-Based Quota Ceiling)

- Corresponding SAD Box: SAD Box 42 ( Item Price ) / Box 46

#block[
#set enum(numbering: "1.", start: 3)
+ Write-Off Status Indicators ( write-off-status )
]

-

- Status Code: PARTIAL-REMAINING

- Meaning: The current SAD deducted part of the approved quota; a positive balance ( remaining-balance-quantity \> 0 ) remains available for future declarations.

-

- Status Code: EXHAUSTED

- Meaning: The current SAD consumed 100% of the remaining balance ( remaining-balance-quantity = 0 ), fully exhausting the permit or Master List line.

-

- Status Code: WRITTEN-OFF

- Meaning: Single-shipment permit has been completely written off and closed by the current SAD.

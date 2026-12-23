Overview

The SAD - Write Off ( ការកាត់កង (Write Off) ) section in the Write Off Tab ( tab-write-off ) of ASYCUDA World is the automated quota, license, and tax-exemption deduction ledger that tracks how each Single Administrative Document (SAD) consumes approved quantities or values from underlying regulatory authorizations. Through real-time integration between ASYCUDA World and the Cambodia National Single Window ( CNSW ) , whenever a declaration references an approved CDC / QIP Master List ( បញ្ជីមេគម្រោងវិនិយោគមានលក្ខណៈសម្បត្តិគ្រប់គ្រាន់ QIP ) , a Ministry or Other Government Agency ( OGA ) Import/Export Permit , a Duty-Free Diplomatic/Aid Exemption Letter , or a Tariff Rate Quota ( Box 39 ) , the system automatically deducts ("writes off") the declared item quantity and/or value and calculates the remaining balance available for future shipments.

Core Operational and Regulatory Control Functions

+ Automated CDC / QIP Master List Quota Deduction: Deducts the exact net mass, supplementary units, or value of production machinery, construction materials, or raw materials imported under CPC 4000 001 / 5100 001 from the investor's annual approved QIP Master List , preventing imports in excess of the approved tax-exempt ceiling.
+ Real-Time CNSW e-Permit / e-License Write-Off: Validates and writes off single-use ( Single-Shipment ) or multi-use ( Multi-Shipment / Partial Shipment ) electronic permits issued via CNSW by ministries such as the Ministry of Commerce ( MOC ), Ministry of Agriculture, Forestry and Fisheries ( MAFF ), Ministry of Health ( MoH ), Ministry of Mines and Energy ( MME ), and Telecommunication Regulator of Cambodia ( TRC ).
+ Audit Trail of Initial, Deducted, and Remaining Balances: Records a transparent item-by-item ledger in the Quota & Exemption Write-Off Grid showing the Initial Approved Quota , Previously Written-Off Quantity/Value , Current SAD Deduction , and Remaining Available Balance .

Sub-Fields and Placeholders Covered in This Section

+ Declaration & Assessment Identification Header (Auto-Populated)

- Customs Office Code & Customs Office Name : Identifies the customs office of SAD lodgement (from SAD Box A).
- Model of Declaration & General Regime : Indicates the declaration regime model ( IM , EX ) and 1-digit general procedure ( 4 , 1 , 5 , 7 , 8 ) from SAD Box 1.
- Registration Year , Registration Serial , Registration Number , & Registration Date : Official SAD registration reference ( C-Number and date).
- Declarant Reference Year & Declarant Reference Number : Declarant's commercial tracking reference from SAD Box 7.
- Assessment Year , Assessment Serial , Assessment Number , Post Entry Amendment Number , & Assessment Date : Official tax assessment reference ( A-Number , post-entry sequence, and date).
- Number of Items : Total commodity items declared in SAD Box 5.
- Declarant Code & Declarant Name : Licensed customs broker/declarant ID and legal name from SAD Box 14.

#block[
#set enum(numbering: "1.", start: 2)
+ Quota & Exemption Write-Off Ledger
]

- Quota & Exemption Write-Off Grid : System-populated and/or declarant-linked ledger table ( write-off-list ) detailing every written-off permit, QIP Master List line, exemption authorization, or tariff quota across all items in the SAD.

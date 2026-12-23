The #strong[SAD - Scanned Document] tab is the electronic document repository in ASYCUDAWorld where customs brokers and declarants upload digital copies (`PDF` or high-resolution scanned images) of all commercial, transport, origin, and regulatory supporting documents linked to the Single Administrative Document (SAD).

Whereas the #strong[SAD - Attached Document] tab registers the structured metadata (document type code, reference number, issuance date, and license write-off quantities), the #strong[SAD - Scanned Document] tab stores the actual electronic files in the #strong[Scanned Electronic Files List]. This enables Customs Verification Officers, Valuation Officers, and Post-Clearance Auditors of the General Department of Customs and Excise (GDCE) to inspect the signed Commercial Invoice, Packing List, Bill of Lading / Air Waybill, Certificate of Origin, and Ministry Permits directly on-screen during Yellow/Red lane documentary checks---supporting paperless customs clearance under #strong[Article 29 of the Law on Customs (2007)] and GDCE e-Customs modernization directives.

#divider()

== Core Sub-Elements
=== Customs Office Code and Customs Office Name
The five-character UN/LOCODE customs office code (`KHPNH`, `KHKOS`, `KHPOP`, `KHMBA`, etc.) and official office name of the office of lodgement, synchronized from #strong[Box A].

=== Model of Declaration and General Regime
The declaration regime model (`IM`, `EX`, etc.) and single-digit general customs procedure code (`4` for Home Use, `1` for Outright Export, `7` for Customs Warehousing, etc.), synchronized from #strong[Box 1].

=== Registration Year, Registration Serial, Registration Number, and Registration Date
The system-generated official registration identifier (`Registration Year`, `Registration Serial` such as `C`, `Registration Number`, and `Registration Date` in `DD/MM/YYYY`) assigned by ASYCUDAWorld upon registration.

=== Declarant Reference Year and Declarant Reference Number
The declarant's internal commercial file year (`YYYY`) and tracking reference number synchronized from #strong[Box 7].

=== Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, and Assessment Date
The system-generated customs duty assessment identifier (`Assessment Year`, `Assessment Serial` such as `A`, `Assessment Number`, `Post Entry Amendment Number`, and `Assessment Date` in `DD/MM/YYYY`) populated when the declaration is assessed.

=== Number of Items
The system-calculated total count of goods items declared on the SAD (synchronized with #strong[Box 5]).

=== Declarant Name and Declarant Code
The registered name and customs broker / declarant identification code synchronized from #strong[Box 14].

=== Company Code (TIN)
The registered Taxpayer Identification Number (`TIN`) of the importing or exporting company, synchronized from #strong[Box 8 (Importer/Consignee)] for imports or #strong[Box 2 (Exporter/Consignor)] for exports.

=== Scanned Electronic Files List
The interactive table displaying all uploaded electronic files (`PDF`, `JPG`, `PNG`) attached to the declaration, including each file's linked document code/description, document reference number, uploaded file name, file size, upload timestamp, and viewing/download controls.

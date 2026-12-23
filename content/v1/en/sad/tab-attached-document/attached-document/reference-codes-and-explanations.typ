This reference guide lists the commonly used #strong[Attached Document Codes] in Cambodia's ASYCUDAWorld environment, organized by document category, along with standard #strong[License Deduction Units of Measurement (UOM)].

#divider()

== 1. Commercial, Financial, and Transport Document Codes
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Attached Document Code], [Attached Document Type Name], [Typical Scope (`Associated Item Number`)], [Explanation & Usage],),
    table.hline(),
    [`001` / `380`], [Commercial Invoice], [`0` (Header) or `1..N`], [Official commercial invoice issued by the seller showing buyer, seller, description of goods, unit price, total price, currency, and Incoterms.],
    [`002` / `271`], [Packing List], [`0` (Header) or `1..N`], [Detailed packing list specifying package types, marks, numbers, net weight, and gross weight per item/container.],
    [`705`], [Bill of Lading (B/L)], [`0` (Header) or `1..N`], [Ocean or river Bill of Lading / Sea Waybill for maritime/waterway shipments (`Box 25 = 1` or `8`).],
    [`740`], [Air Waybill (AWB)], [`0` (Header) or `1..N`], [Master or House Air Waybill (`MAWB`/`HAWB`) for air cargo (`Box 25 = 4`).],
    [`730`], [Road Consignment Note / Manifest], [`0` (Header) or `1..N`], [Cross-border road transport waybill or truck manifest (`Box 25 = 3`).],
    [`004` / `520`], [Insurance Policy / Certificate], [`0` (Header)], [Marine/air/transit cargo insurance policy or certificate substantiating the insurance premium on the Valuation Note.],
    [`005`], [Freight Invoice / Statement], [`0` (Header)], [Official freight statement from the carrier or forwarder when freight is not printed on the B/L or AWB.],
  )]
  , kind: table
  )

#divider()

== 2. Preferential and Non-Preferential Certificates of Origin (C/O)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Attached Document Code], [Attached Document Type Name], [Associated Free Trade Agreement (`Box 36`)],),
    table.hline(),
    [`861` / `003`], [Certificate of Origin Form D (ATIGA)], [ASEAN Trade in Goods Agreement (`AFTA` / `ATIGA`) --- including electronic Form D via ASEAN Single Window (`ASW`).],
    [`862`], [Certificate of Origin Form E (ACFTA)], [ASEAN--China Free Trade Area (`ACFTA`).],
    [`863`], [Certificate of Origin Form AK (AKFTA)], [ASEAN--Korea Free Trade Area (`AKFTA`).],
    [`864`], [Certificate of Origin Form AJ (AJCEP)], [ASEAN--Japan Comprehensive Economic Partnership (`AJCEP`).],
    [`865`], [Certificate of Origin Form AANZ], [ASEAN--Australia--New Zealand Free Trade Area (`AANZFTA`).],
    [`866`], [Certificate of Origin Form AI (AIFTA)], [ASEAN--India Free Trade Area (`AIFTA`).],
    [`867`], [Certificate of Origin Form AHK], [ASEAN--Hong Kong, China Free Trade Agreement (`AHKFTA`).],
    [`868`], [Certificate of Origin Form RCEP], [Regional Comprehensive Economic Partnership (`RCEP`).],
    [`869`], [Certificate of Origin Form CCFTA], [Cambodia--China Free Trade Agreement (`CCFTA`).],
    [`870`], [Certificate of Origin Form CKFTA], [Cambodia--Korea Free Trade Agreement (`CKFTA`).],
  )]
  , kind: table
  )

#divider()

== 3. Regulatory Permits, Licenses, and Exemption Authorizations (Cambodia NSW)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Attached Document Code], [Attached Document Type Name], [Issuing Ministry / Authority],),
    table.hline(),
    [`851`], [QIP Master List / Import Authorization], [Council for the Development of Cambodia (`CDC`) / GDCE --- used for duty-exempt imports of production equipment, construction materials, and production inputs under a Qualified Investment Project (`QIP`).],
    [`852`], [Sanitary / Phytosanitary (SPS) Permit], [Ministry of Agriculture, Forestry and Fisheries (`MAFF`) --- required for live animals, meat, plants, seeds, fertilizers, and agricultural pesticides.],
    [`853`], [Pharmaceutical / Medical Import Permit], [Ministry of Health (`MoH`) --- required for medicines, vaccines, medical equipment, and cosmetics.],
    [`854`], [Ministry of Commerce Import/Export License], [Ministry of Commerce (`MOC`) --- required for restricted commercial goods, precious metals/gems, and controlled exports.],
    [`855`], [Telecommunication Equipment Type Approval / Permit], [Ministry of Post and Telecommunications (`MPTC`) --- required for radio, telecom, and network transceiver equipment.],
    [`856`], [Industrial / Chemical / Energy Import Permit], [Ministry of Mines and Energy (`MME`) / Ministry of Industry, Science, Technology & Innovation (`MISTI`) / Ministry of Environment (`MoE`) --- required for petroleum products, chemical precursors, and ozone-depleting substances.],
    [`857`], [MEF / GDCE Duty Exemption Letter], [Ministry of Economy and Finance (`MEF`) / General Department of Customs and Excise (`GDCE`) --- special tax/duty relief authorization (`State Charge`, diplomatic, NGO, or public infrastructure projects).],
  )]
  , kind: table
  )

#divider()

== 4. Common License Deduction Units of Measurement (`License Deduction Unit of Measurement`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([UOM Code], [Description], [Typical License Write-Off Application],),
    table.hline(),
    [`KGM`], [Kilograms], [Net mass write-off for raw materials, chemicals, fertilizers, and food products (`Box 38`).],
    [`TNE`], [Metric Tonnes ($1\,000 upright(" kg")$)], [Bulk commodities, cement, steel, and petroleum imports.],
    [`NMB` / `U`], [Number of Units / Pieces], [Machinery, vehicles, telecom devices, and equipment on CDC Master Lists (`Box 41`).],
    [`LTR`], [Litres], [Beverages, liquid fuels, and liquid chemical permits (`Box 41`).],
    [`SET`], [Number of Sets], [Complete production line sets on QIP Master Lists.],
    [`USD`], [US Dollars (Value-Based Quota)], [Permits or Master List lines capped by monetary value (`Box 42`).],
  )]
  , kind: table
  )

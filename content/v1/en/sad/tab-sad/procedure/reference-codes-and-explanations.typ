== Part 1: Common 4-Digit Extended Procedure Codes (`Extended Procedure Code (4-digit)`)
Per #strong[Prakas No. 1447 MEF.BK] and GDCE ASYCUDA World configurations, the 4-digit Extended Procedure Code combines the #strong[Requested Procedure (Digits 1--2)] and the #strong[Previous Procedure (Digits 3--4)]:

#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([4-Digit Code], [Box 1 Model], [Requested Regime (Digits 1--2)], [Previous Regime (Digits 3--4)], [Explanation and Typical Commercial Use],),
    table.hline(),
    [`4000`], [`IM 4`], [`40` (Home Consumption)], [`00` (None)], [#strong[Direct Import for Home Consumption]: Goods imported directly from abroad for permanent domestic sale or use upon payment (or statutory exemption) of duties and taxes.],
    [`4071`], [`IM 4`], [`40` (Home Consumption)], [`71` (Bonded Warehouse)], [#strong[Clearance for Home Consumption Ex-Bonded Warehouse]: Goods removed from a licensed customs warehouse (`7100`) and released into the domestic market.],
    [`4051`], [`IM 4`], [`40` (Home Consumption)], [`51` (Inward Processing)], [#strong[Home Consumption After Inward Processing]: Authorized domestic diversion of raw materials, scrap, or finished goods originally imported under `5100`.],
    [`4053`], [`IM 4`], [`40` (Home Consumption)], [`53` (Temporary Admission)], [#strong[Home Consumption After Temporary Admission]: Goods originally imported temporarily (`5300`) that are authorized to remain permanently in Cambodia upon duty payment.],
    [`5100`], [`IM 5`], [`51` (Inward Processing)], [`00` (None)], [#strong[Temporary Admission for Inward Processing]: Importation of raw materials, components, and packaging for manufacturing/processing into export products.],
    [`5300`], [`IM 5`], [`53` (Temporary Admission)], [`00` (None)], [#strong[Temporary Admission for Return in Same State]: Temporary import of machinery, exhibition goods, or project equipment to be re-exported without alteration.],
    [`7100`], [`IM 7`], [`71` (Customs Warehousing)], [`00` (None)], [#strong[Entry into Customs Bonded Warehouse]: Direct placement of imported goods into a licensed customs warehouse under duty suspension (requires #strong[Box 49]).],
    [`1000`], [`EX 1`], [`10` (Permanent Export)], [`00` (None)], [#strong[Outright Permanent Export]: Direct permanent export of domestic or nationalized goods from Cambodia.],
    [`1051` / `3051`], [`EX 1` / `EX 3`], [`10` / `30` (Export / Re-Export)], [`51` (Inward Processing)], [#strong[Export / Re-Export After Inward Processing]: Export of finished garments, footwear, or manufactured goods discharging raw materials imported under `5100` / QIP.],
    [`3053`], [`EX 3`], [`30` (Re-Export)], [`53` (Temporary Admission)], [#strong[Re-Export After Temporary Admission]: Re-export of machinery, exhibition items, or equipment discharging a prior `5300` declaration.],
    [`3071`], [`EX 3`], [`30` (Re-Export)], [`71` (Bonded Warehouse)], [#strong[Re-Export Ex-Customs Bonded Warehouse]: Re-export of duty-suspended goods directly from a bonded warehouse to a foreign destination.],
    [`8000`], [`TR 8` / `IM 8`], [`80` (Customs Transit)], [`00` (None)], [#strong[Customs Transit]: Movement of goods under customs seal from an office of entry to an inland office, SEZ, or exit border office.],
  )]
  , kind: table
  )

#divider()

== Part 2: Common 3-Digit National Procedure Codes (`National Procedure Code (3-digit)`)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([3-Digit Code], [Category], [Explanation and Legal Basis],),
    table.hline(),
    [`000`], [#strong[Standard Regime (No National Exemption)]], [Standard customs procedure where duties and taxes are calculated according to the Cambodia Customs Tariff (MFN or Box 36 FTA rate) with no special national exemption.],
    [`001`], [#strong[Diplomatic & Consular Relief]], [Duty and tax exemption for accredited diplomatic missions, embassies, and international organizations under the Vienna Convention and Law on Customs Article 26.],
    [`010` / `020`], [#strong[Government / Public Aid / Grant Projects]], [Customs duties and taxes borne by the State (or exempted) for official development assistance (ODA), grant-aid projects, or public infrastructure contracts approved by MEF.],
    [`030` / `032`], [#strong[Qualified Investment Project (QIP) / SEZ Incentives]], [Importation of production equipment, construction materials, and production inputs exempted under the Law on Investment of the Kingdom of Cambodia via an approved CDC/GDCE #strong[Master List] on the Cambodia National Single Window (CNSW).],
    [`040` / `050`], [#strong[Specific Sectoral / Agricultural Incentives]], [Special tariff/VAT relief for designated agricultural inputs, breeding stock, or priority industries under specific Royal Government Sub-Decrees.],
  )]
  , kind: table
  )

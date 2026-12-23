ASYCUDA World validates Box 41 (#strong[41 - Supplementary Units]) against commodity classification, packages, vehicle/license records, and valuation modules:

+ #strong[Box 41 vs. Box 33 (`commodity-code` --- 33 - Commodity Code (HS)):]
  - #strong[Supplementary Unit Code] is strictly bound to the 8-digit AHTN code in Box 33. If the tariff line in `TAR.TAB` mandates a supplementary unit (`U`, `LTR`, `MTK`, etc.), ASYCUDA World blocks registration if #strong[Supplementary Unit Quantity] is missing or `<= 0`.
+ #strong[Box 41 vs. Box 31 (`packages-and-description-of-goods` --- 31 - Packages and Description of Goods):]
  - While Box 31 records the #strong[number of shipping packages] (e.g., `50 Cartons`), Box 41 records the #strong[statistical unit quantity of the commodity itself] (e.g., `500` laptops in #strong[Supplementary Unit Quantity] when packed 10 per carton). For unpacked complete vehicles (`PK` / `NE` in Box 31), the number of units in Box 41 matches the number of vehicles.
+ #strong[Box 41 vs. Vehicles Tab (`tab-vehicles`):]
  - For motor vehicles, motorcycles, and chassis classified under Chapter 87, #strong[Supplementary Unit Quantity] (`U`) in Box 41 must equal the exact number of individual vehicle chassis/VIN records entered in the #strong[Vehicles Tab (`tab-vehicles`)] for that item line.
+ #strong[Box 41 vs. CVDS Tab (`tab-cvds`) & Box 42 (`item-price`):]
  - When the commodity is monitored under the Customs Valuation Database System (`tab-cvds`) on a per-unit (`U`) or per-liter (`LTR`) basis, the quantity declared in #strong[Supplementary Unit Quantity] must reconcile with the unit quantity evaluated in CVDS.
+ #strong[Box 41 vs. Box 44 / CNSW Permits (`tab-attached-document`):]
  - When writing off a quantitative import/export permit or license from the Cambodia National Single Window (CNSW) expressed in units (`U`) or liters (`LTR`), #strong[Supplementary Unit Quantity] in Box 41 cannot exceed the remaining authorized quota on the permit.

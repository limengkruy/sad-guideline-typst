The #strong[SAD - Vehicles] tab is the dedicated automotive and self-propelled machinery specification register in ASYCUDAWorld. Whenever a Single Administrative Document (SAD) declares commodities classified under #strong[HS Chapter 87] (Motor cars, SUVs, pickup trucks, commercial trucks, buses, tractors, motorcycles, and trailers---such as headings `8701`, `8702`, `8703`, `8704`, `8705`, `8711`, and `8716`) or self-propelled heavy construction/agricultural machinery under #strong[HS Chapter 84] (`8426`, `8427`, `8429`, `8430`), ASYCUDAWorld requires the declarant to complete the #strong[SAD - Vehicles] tab for each individual vehicle unit.

In the Kingdom of Cambodia, completing the #strong[SAD - Vehicles] tab serves three critical statutory and fiscal purposes under the #strong[Law on Customs (2007)], #strong[Sub-Decree No. 370 ANKr.BK on Prohibited and Restricted Goods], and #strong[GDCE Vehicle Valuation & Vignette Regulations]:

+ #strong[Accurate Tariff Classification & Special Tax (`ST`) Calculation:] Vehicle Import Duty (`CD` --- typically `0%`, `7%`, `15%`, or `35%`) and Special Tax (`ST` --- ranging from `10%` to `70%` depending on propulsion type `ICE` vs. `Hybrid` vs. pure `Electric EV`, vehicle category, and cylinder displacement in `CC`) depend directly on the technical specifications recorded here.
+ #strong[Enforcement of Statutory Import Restrictions (Left-Hand Drive Mandate):] Verifies compliance with Royal Government of Cambodia regulations prohibiting the commercial importation of #strong[Right-Hand Drive (`RHD`)] passenger vehicles and regulating used vehicle age/technical standards.
+ #strong[Issuance of the Customs Vehicle Import Certificate / Vignette (`ស្លាកសញ្ញាសម្គាល់យានយន្តនាំចូល / បង្កាន់ដៃពន្ធគយយានយន្ត`) & MPWT Data Exchange:] Upon duty payment and customs release, the exact #strong[Chassis Number / VIN (17-character)], #strong[Engine Serial Number], #strong[Vehicle Brand / Make], #strong[Vehicle Model], #strong[Manufacturing / Model Year], and #strong[Vehicle Exterior Color] recorded on this tab are printed on the official Customs Vehicle Vignette and transmitted electronically to the #strong[Ministry of Public Works and Transport (MPWT)] for vehicle registration and license plate issuance.

#divider()

== Core Sub-Elements
=== Customs Office Code and Customs Office Name
The five-character UN/LOCODE customs office code (`KHKOS`, `KHPNH`, `KHPOP`, `KHMBA`, etc.) and official office name of the office of lodgement, synchronized from #strong[Box A].

=== Model of Declaration and General Regime
The declaration regime model (`IM`, `EX`, etc.) and single-digit general customs procedure code (`4` for Home Use, `7` for Customs Warehousing, etc.), synchronized from #strong[Box 1].

=== Registration Year, Registration Serial, Registration Number, and Registration Date
The system-generated official registration identifier (`Registration Year`, `Registration Serial` such as `C`, `Registration Number`, and `Registration Date` in `DD/MM/YYYY`).

=== Declarant Reference Year and Declarant Reference Number
The declarant's internal commercial file year (`YYYY`) and tracking reference number synchronized from #strong[Box 7].

=== Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, and Assessment Date
The system-generated customs duty assessment identifier (`Assessment Year`, `Assessment Serial` such as `A`, `Assessment Number`, `Post Entry Amendment Number`, and `Assessment Date` in `DD/MM/YYYY`).

=== Number of Items, Declarant Code, and Declarant Name
The total count of SAD items (#strong[Box 5]) and the customs broker / declarant identification code and name (#strong[Box 14]).

=== Item Number
The SAD item line number (`1`, `2`, `3`, etc. matching #strong[Box 32]) to which the vehicle belongs. If a single SAD item line covers multiple identical fleet vehicles (e.g., `5 NMB` of identical pickup trucks), 5 separate rows are entered under that #strong[Item Number] in the #strong[Declared Vehicles Master Grid]---one row per unique VIN.

=== Vehicle Category / Type
The classification category of the vehicle (e.g., `PASSENGER CAR / SEDAN`, `SUV`, `PICKUP TRUCK`, `COMMERCIAL TRUCK`, `BUS / VAN`, `MOTORCYCLE`, `TRACTOR / HEAVY MACHINERY`).

=== Vehicle Brand / Make and Vehicle Model
The manufacturer make/brand (e.g., `TOYOTA`, `LEXUS`, `BYD`, `FORD`, `MERCEDES-BENZ`, `ISUZU`, `HONDA`) and the specific commercial model designation (e.g., `CAMRY`, `RX350`, `ATTO 3`, `RANGER WILDTRAK`, `FVR34`).

=== Manufacturing / Model Year
The four-digit calendar year of manufacture / model year (`YYYY`) verified from the manufacturer build plate and 10th character of the 17-character VIN.

=== Vehicle Condition
Indicates whether the vehicle is brand new (`NEW`) or second-hand / pre-owned (`USED`).

=== Steering Wheel Position
Specifies the steering configuration: #strong[Left-Hand Drive (`LHD`)] (standard legal requirement in Cambodia) or #strong[Right-Hand Drive (`RHD`)] (prohibited for general importation unless covered by a specific Royal Government exemption for specialized off-road/engineering equipment).

=== Engine Power / Cylinder Capacity and Engine Power Unit Code
The engine displacement volume or electric motor power output (`Engine Power / Cylinder Capacity`) paired with its measurement unit (`Engine Power Unit Code`):

- `CC` (Cubic Centimetres, $upright("cm")^3$) for internal combustion (`Gasoline`, `Diesel`) and `Hybrid` / `PHEV` vehicles;
- `KW` (Kilowatts) or `HP` (Horsepower) for pure Battery Electric Vehicles (`EV`) and heavy industrial machinery.

=== Gross Vehicle Weight Rating (GVWR in kg)
The manufacturer's maximum authorized loaded mass (`GVWR`) in kilograms (`kg`), critical for distinguishing commercial goods vehicles under #strong[HS 8704] (e.g., `GVWR <= 5,000 kg` vs. `> 5,000 kg` to `20,000 kg` vs. `> 20,000 kg`).

=== Chassis Number / VIN (17-character)
The unique 17-character alphanumeric #strong[Vehicle Identification Number (`VIN`)] (ISO 3779) or frame/chassis serial number permanently stamped on the vehicle chassis.

=== Engine Serial Number
The unique serial number stamped on the internal combustion engine block or electric traction motor casing.

=== Vehicle Exterior Color
The primary exterior body paint color of the vehicle (e.g., `WHITE`, `BLACK`, `SILVER`, `GREY`, `BLUE`, `RED`).

=== Fuel / Propulsion Type
The propulsion technology of the vehicle (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV` Plug-in Hybrid, or `ELECTRIC / EV`).

=== Maximum Speed (km/h)
The manufacturer-rated maximum design speed in kilometres per hour (`km/h`).

=== Vehicle Technical Specifications
Additional technical attributes required for valuation and MPWT registration---such as number of seats (`5 SEATS`, `7 SEATS`, `15 SEATS`), number of axles (`2 AXLES`, `3 AXLES`), drivetrain (`4WD`/`AWD`/`2WD`), battery capacity (`kWh` for EVs), or trim package.

=== Declared Vehicles Master Grid
The master table listing all individual vehicle records declared across the SAD.

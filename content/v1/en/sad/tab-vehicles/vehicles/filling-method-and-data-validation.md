This guide provides step-by-step instructions for completing the **SAD - Vehicles** tab in ASYCUDAWorld and details the data validation rules for all 35 sub-elements.

---

## Step-by-Step Filling Method

### Step 1: Complete the SAD Item Segment for the Vehicle (`Boxes 31–47`)
1. On the main SAD Item Segment, enter the 8-digit AHTN commodity code for the vehicle in **Box 33** (e.g., `8703.80.99` for a new Battery Electric SUV, `8703.23.65` for a gasoline SUV `1,500–3,000 cc`, or `8704.22.29` for a diesel commercial truck), the gross/net weight in **Boxes 35 & 38**, and the exact unit count (`NMB`) in **Box 41**.

### Step 2: Enter Technical Identification Data on the SAD - Vehicles Tab
1. Open the **Vehicles** tab. Verify that the 18 header fields (**Customs Office Code**, **Model of Declaration**, **General Regime**, **Declarant Code**, etc.) are populated from the SAD Header.
2. In **Item Number**, enter or select the SAD item number (`1`, `2`, etc.) corresponding to the vehicle item.
3. Select the **Vehicle Category / Type** (e.g., `SUV`, `SEDAN`, `PICKUP`, `TRUCK`, `MOTORCYCLE`), **Vehicle Brand / Make** (e.g., `BYD`, `TOYOTA`, `LEXUS`, `ISUZU`), and enter the exact **Vehicle Model** (e.g., `ATTO 3`, `HILUX REVO`, `RX350`).
4. Enter the 4-digit **Manufacturing / Model Year** (e.g., `2026` or `2023`), select **Vehicle Condition** (`NEW` or `USED`), and select **Steering Wheel Position** (`LHD`).
5. Enter **Engine Power / Cylinder Capacity** and select **Engine Power Unit Code**:
   - For gasoline, diesel, or hybrid vehicles, enter the exact cylinder displacement in cubic centimetres (e.g., `2755`) and select `CC`.
   - For pure electric vehicles (`EV`), enter the rated electric motor output in kilowatts (e.g., `150`) and select `KW`.
6. Enter the **Gross Vehicle Weight Rating (GVWR in kg)** from the manufacturer's specification plate.
7. Carefully type the 17-character **Chassis Number / VIN (17-character)** (verifying every character against the physical chassis stamping, Export Certificate, and Bill of Lading—note that standard ISO 3779 VINs never contain the letters `I`, `O`, or `Q`) and the **Engine Serial Number**.
8. Select **Vehicle Exterior Color** and **Fuel / Propulsion Type** (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV`, or `EV`), and enter **Maximum Speed (km/h)**.
9. In **Vehicle Technical Specifications**, enter seating capacity, drive configuration (`4WD`/`2WD`), trim level, and (for EVs) battery capacity in `kWh` (e.g., `5 SEATS, FWD, 60.48 KWH BLADE BATTERY, EXTENDED RANGE`).
10. Add the vehicle record to the **Declared Vehicles Master Grid**. If the SAD item covers multiple vehicles (`Box 41 > 1`), repeat Steps 2–10 for each individual vehicle until the count of rows for that item in **Declared Vehicles Master Grid** equals **Box 41**.

---

## Field-Level Data Validation Table

| Sub-Element | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Header Identification Fields (18 fields)** | Text / Number | Standard SAD Header formats | Read-only; synchronized with SAD Header (`Boxes A, 1, 5, 7, 14`). |
| **Item Number** | Number | Integer `(1..999)` | Must correspond to a valid vehicle item line in Box 32/Box 33. |
| **Vehicle Category / Type** | Text | Up to 30 characters | Must be a valid GDCE vehicle category code/name. |
| **Vehicle Brand / Make** | Text | Up to 35 characters | Mandatory; valid manufacturer make (`TOYOTA`, `LEXUS`, `BYD`, `FORD`, etc.). |
| **Vehicle Model** | Text | Up to 50 characters | Mandatory; specific model and series name. |
| **Manufacturing / Model Year** | Number | 4-digit year (`YYYY`) | Must be a valid year `1990 <= Year <= Current Year + 1` and consistent with VIN 10th character. |
| **Vehicle Condition** | Text | `NEW` or `USED` | Mandatory; must match the HS subheading ("New" vs. "Other/Used") in Box 33 where applicable. |
| **Steering Wheel Position** | Text | `LHD` (or `RHD` / `CENTER`) | Must be `LHD` for standard road vehicles under Cambodian law. |
| **Engine Power / Cylinder Capacity** | Number | Decimal `(10,2)` | Must be `> 0` (for powered vehicles) and match the cylinder/power bracket of Box 33. |
| **Engine Power Unit Code** | Text | `CC`, `KW`, or `HP` | `CC` for ICE/Hybrid; `KW` or `HP` for pure Electric (`EV`). |
| **Gross Vehicle Weight Rating (GVWR in kg)** | Number | Decimal `(12,2)` | Must be `>= Item Net Mass` per unit and match the GVWR bracket for HS 8704 trucks. |
| **Chassis Number / VIN (17-character)** | Text | 17 alphanumeric chars (`[A-HJ-NPR-Z0-9]{17}`) for ISO VIN (or manufacturer chassis format) | Mandatory; must be unique across the declaration and free of forbidden letters (`I`, `O`, `Q` in ISO VINs). |
| **Engine Serial Number** | Text | Up to 30 alphanumeric chars | Mandatory for all powered vehicles; stamped serial on engine/motor block. |
| **Vehicle Exterior Color** | Text | Up to 25 characters | Mandatory; primary body paint color. |
| **Fuel / Propulsion Type** | Text | Up to 20 characters | Must match propulsion subheading in Box 33 (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV`, `EV`). |
| **Maximum Speed (km/h)** | Number | Integer `(1..400)` | Manufacturer rated top speed in `km/h`. |
| **Vehicle Technical Specifications** | Text | Up to 250 characters | Seating count, axles, drivetrain (`4WD`/`2WD`), trim, battery capacity. |
| **Declared Vehicles Master Grid** | List / Array | Structured vehicle records | Total rows for each Item Number must equal the supplementary unit count (`NMB`) in Box 41. |

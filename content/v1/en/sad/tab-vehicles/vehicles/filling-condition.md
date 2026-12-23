Completion of the **SAD - Vehicles** tab is **strictly mandatory** whenever any item in **Box 33 (Commodity Code)** falls under **HS Chapter 87** (motor vehicles, motorcycles, tractors, trailers) or designated self-propelled machinery headings under **HS Chapter 84**. ASYCUDAWorld will block declaration registration if an HS code requiring vehicle specification is declared without a matching entry in the **Declared Vehicles Master Grid**.

---

## Summary Condition Matrix

| Sub-Element | Motor Vehicles (`HS 8701`–`8705`) | Motorcycles (`HS 8711`) | Trailers (`HS 8716`) & Self-Propelled Machinery (`HS 8427`/`8429`) |
| :--- | :--- | :--- | :--- |
| **Header Identification Fields (18 fields: Office, Regime, Registration, Assessment, Declarant)** | **System-Populated** (Read-Only) | **System-Populated** (Read-Only) | **System-Populated** (Read-Only) |
| **Item Number** | **Mandatory** (Must match Box 32) | **Mandatory** (Must match Box 32) | **Mandatory** (Must match Box 32) |
| **Vehicle Category / Type** | **Mandatory** | **Mandatory** | **Mandatory** |
| **Vehicle Brand / Make & Vehicle Model** | **Mandatory** | **Mandatory** | **Mandatory** |
| **Manufacturing / Model Year** | **Mandatory** (`YYYY`) | **Mandatory** (`YYYY`) | **Mandatory** (`YYYY`) |
| **Vehicle Condition** | **Mandatory** (`NEW` or `USED`) | **Mandatory** (`NEW` or `USED`) | **Mandatory** (`NEW` or `USED`) |
| **Steering Wheel Position** | **Mandatory** (`LHD`) | **Mandatory** (`CENTER` / `LHD` default) | **Mandatory** (`LHD` / `N/A` for trailers) |
| **Engine Power / Cylinder Capacity & Engine Power Unit Code** | **Mandatory** (`CC` for ICE/Hybrid; `KW`/`HP` for pure EV) | **Mandatory** (`CC` or `KW`) | **Conditional** - Mandatory for powered machinery; `0` for non-powered trailers |
| **Gross Vehicle Weight Rating (GVWR in kg)** | **Mandatory** (Crucial for HS 8704 trucks) | **Mandatory** | **Mandatory** |
| **Chassis Number / VIN (17-character)** | **Mandatory** (Unique 17-char ISO VIN) | **Mandatory** (Frame/VIN number) | **Mandatory** (Chassis/Serial number) |
| **Engine Serial Number** | **Mandatory** (Engine block or EV motor serial) | **Mandatory** | **Conditional** - Mandatory if powered (`N/A` for non-powered trailers) |
| **Vehicle Exterior Color** | **Mandatory** | **Mandatory** | **Mandatory** |
| **Fuel / Propulsion Type** | **Mandatory** (`GASOLINE`, `DIESEL`, `HYBRID`, `PHEV`, `EV`) | **Mandatory** (`GASOLINE`, `EV`) | **Conditional** (`DIESEL`, `EV`, or `NONE` for trailers) |
| **Maximum Speed (km/h)** | **Mandatory** | **Mandatory** | **Optional / Conditional** |
| **Vehicle Technical Specifications** | **Mandatory** (Seat count, drivetrain, trim, battery kWh) | **Optional / Recommended** | **Recommended** (Payload capacity, axle count) |
| **Declared Vehicles Master Grid** | **Mandatory** (1 row per physical unit) | **Mandatory** (1 row per physical unit) | **Mandatory** (1 row per physical unit) |

---

## Detailed Condition Rules

### 1. One Row Per Physical Vehicle Unit (Matching Box 41 Supplementary Units)
- Every physical vehicle or motorcycle imported or exported must have its own individual row in the **Declared Vehicles Master Grid** with a unique **Chassis Number / VIN (17-character)** and **Engine Serial Number**.
- If **Box 41 (Supplementary Units)** for Item `1` declares `5 NMB` (five identical commercial trucks), the **Declared Vehicles Master Grid** must contain **5 distinct rows** linked to `Item Number = 1`.

### 2. Steering Wheel Position (`LHD` vs. `RHD` Prohibition)
- Under Cambodian law (**Sub-Decree No. 370 ANKr.BK** and Royal Government directives on road traffic safety), the importation of **Right-Hand Drive (`RHD`)** passenger cars, SUVs, pickups, and commercial trucks is **strictly prohibited**.
- **Steering Wheel Position** must be `LHD` (Left-Hand Drive) unless the vehicle is specialized engineering/firefighting equipment accompanied by an explicit Royal Government / MEF exemption authorization registered in the **Attached Document** tab.

### 3. Engine Power / Cylinder Capacity & Fuel / Propulsion Type Alignment with HS Code (Box 33)
- For internal combustion (`GASOLINE`, `DIESEL`) and hybrid (`HYBRID`, `PHEV`) vehicles under **HS 8703 / 8704 / 8711**, **Engine Power Unit Code** must be `CC` and **Engine Power / Cylinder Capacity** must fall within the exact cylinder capacity bracket of the 8-digit AHTN code declared in **Box 33** (for example, `<= 1,500 cc`, `1,501–3,000 cc`, or `> 3,000 cc`).
- For pure Battery Electric Vehicles (`EV` under `HS 8703.80`), **Fuel / Propulsion Type** must be `EV` (or `ELECTRIC`) and **Engine Power Unit Code** must be `KW` (or `HP`).

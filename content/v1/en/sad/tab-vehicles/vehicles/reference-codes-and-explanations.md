This reference section provides standard codes and classification guidelines for completing the **SAD - Vehicles** tab in ASYCUDAWorld.

---

## 1. Vehicle Category / Type Codes (`Vehicle Category / Type`)

| Category Code / Label | Description (EN / KH) | Primary AHTN Heading (`Box 33`) |
| :--- | :--- | :--- |
| `SEDAN` / `PASSENGER CAR` | Passenger Car / Sedan (`រថយន្តទេសចរណ៍`) | `8703` |
| `SUV` | Sport Utility Vehicle / Station Wagon (`រថយន្ត SUV`) | `8703` |
| `PICKUP` | Pickup Truck (Double Cab / Single Cab) (`រថយន្តភីកអាប់`) | `8703` / `8704` (depending on cab/bed configuration) |
| `BUS` / `MINIBUS` | Public-Transport Passenger Vehicle ($\ge 10$ seats) (`រថយន្តក្រុង / រថយន្តដឹកអ្នកដំណើរ`) | `8702` |
| `TRUCK` | Commercial Goods Transport Lorry / Dump Truck (`រថយន្តដឹកទំនិញ`) | `8704` |
| `TRACTOR` | Road Tractor for Semi-Trailers / Agricultural Tractor (`ក្បាលរថយន្តសណ្តោង / ត្រាក់ទ័រ`) | `8701` |
| `SPECIAL PURPOSE` | Crane Lorry, Fire Engine, Concrete Mixer, Ambulance (`រថយន្តប្រើប្រាស់ពិសេស`) | `8705` |
| `MOTORCYCLE` | Motorcycle, Scooter, Electric Moped, Tricycle (`ទោចក្រយានយន្ត / ត្រីចក្រយានយន្ត`) | `8711` |
| `TRAILER` | Semi-Trailer / Cargo Trailer (`រ៉ឺម៉ក / សឺមីរ៉ឺម៉ក`) | `8716` |
| `MACHINERY` | Self-Propelled Excavator, Loader, Bulldozer, Forklift (`គ្រឿងចក្រវិស្វកម្ម`) | `8426` / `8427` / `8429` |

---

## 2. Condition, Steering, Power Unit, and Fuel / Propulsion Codes

### A. Vehicle Condition (`Vehicle Condition`)
- `NEW`: Brand-new, unregistered vehicle imported directly from the manufacturer/distributor.
- `USED`: Pre-owned / second-hand vehicle previously registered or used overseas.

### B. Steering Wheel Position (`Steering Wheel Position`)
- `LHD`: **Left-Hand Drive (`ចង្កូតឆ្វេង`)** - Mandatory standard for road vehicles in Cambodia.
- `RHD`: **Right-Hand Drive (`ចង្កូតស្តាំ`)** - Prohibited for general importation under Cambodian law; restricted to approved special-purpose engineering vehicles with MEF/RGC authorization.

### C. Engine Power Unit Code (`Engine Power Unit Code`)
- `CC`: **Cubic Centimetres ($\text{cm}^3$)** - Used for internal combustion engines (`GASOLINE`, `DIESEL`) and `HYBRID`/`PHEV` engines.
- `KW`: **Kilowatts ($\text{kW}$)** - Standard power unit for pure Battery Electric Vehicles (`EV`).
- `HP`: **Horsepower ($\text{HP}$)** - Used for heavy agricultural/construction machinery or marine engines where rated in horsepower.

### D. Fuel / Propulsion Type (`Fuel / Propulsion Type`)
- `GASOLINE`: Spark-ignition petrol internal combustion engine (`សាំង`).
- `DIESEL`: Compression-ignition diesel internal combustion engine (`ម៉ាស៊ូត`).
- `HYBRID`: Non-plug-in hybrid electric vehicle (`HEV` - `ហ៊ីប្រ៊ីដ`).
- `PHEV`: Plug-in hybrid electric vehicle (`PHEV`).
- `EV` / `ELECTRIC`: Pure Battery Electric Vehicle (`អគ្គិសនីសុទ្ធ EV` - zero tailpipe emissions, eligible for reduced Special Tax rates under Cambodian fiscal incentives).

---

## 3. ISO 3779 17-Character VIN Structure (`Chassis Number / VIN (17-character)`)

| VIN Character Positions | Section Name | Information Encoded |
| :--- | :--- | :--- |
| **Positions 1–3** | **WMI** (World Manufacturer Identifier) | Country of manufacture and manufacturer brand (e.g., `JTE`/`JTD` = Toyota Japan, `LGX` = BYD China, `1FM` = Ford USA, `MRO` = Toyota Thailand). |
| **Positions 4–8** | **VDS** (Vehicle Descriptor Section) | Body style, model series, platform, restraint system, and engine/motor type. |
| **Position 9** | **Check Digit** | Security check digit (`0`–`9` or `X`) verifying VIN mathematical validity. |
| **Position 10** | **VIS Model Year Code** | Encodes the **Manufacturing / Model Year** (e.g., `N` = `2022`, `P` = `2023`, `R` = `2024`, `S` = `2025`, `T` = `2026`). |
| **Position 11** | **Assembly Plant Code** | Manufacturer's specific factory plant code. |
| **Positions 12–17** | **Sequential Production Number** | Unique 6-digit serial number of the individual vehicle chassis. |

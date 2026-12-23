ASYCUDAWorld performs strict cross-field validations between the **SAD - Vehicles** tab, the SAD Item Segment (**Boxes 31, 32, 33, 35, 38, 41, 42, 47**), the **Valuation Note**, and the **GDCE Vehicle Valuation Reference Schedule**.

---

## 1. Cross-Checks with SAD Item Segment Boxes

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **VEH-01** | **Declared Vehicles Master Grid** Row Count ↔ **Box 41 (Supplementary Units)** | For any item classified under HS Chapter 87 (or vehicle-tracked HS 84 headings), the number of vehicle rows entered in **Declared Vehicles Master Grid** for that **Item Number** must equal the exact quantity (`NMB`) declared in **Box 41**. |
| **VEH-02** | **Fuel / Propulsion Type**, **Engine Power / Cylinder Capacity**, **Engine Power Unit Code** ↔ **Box 33 (HS/AHTN Code)** | The propulsion type and engine cylinder capacity (`CC`) or electric motor rating (`KW`) must match the 8-digit AHTN subheading in **Box 33**:<br>• Spark-ignition (`GASOLINE`): `8703.21` ($\le 1,000\text{ cc}$), `8703.22` ($1,001\text{–}1,500\text{ cc}$), `8703.23` ($1,501\text{–}3,000\text{ cc}$), `8703.24` ($> 3,000\text{ cc}$).<br>• Compression-ignition (`DIESEL`): `8703.31` ($\le 1,500\text{ cc}$), `8703.32` ($1,501\text{–}2,500\text{ cc}$), `8703.33` ($> 2,500\text{ cc}$).<br>• Hybrid (`HYBRID` / `PHEV`): `8703.40`–`8703.70`.<br>• Pure Battery Electric (`EV`): `8703.80`. |
| **VEH-03** | **Gross Vehicle Weight Rating (GVWR in kg)** ↔ **Box 33 (`HS 8704`)** & **Box 35 / Box 38** | For commercial trucks under **HS 8704**, **Gross Vehicle Weight Rating (GVWR in kg)** must match the AHTN weight subheading ($\le 5\text{ tonnes}$, $5\text{–}20\text{ tonnes}$, or $> 20\text{ tonnes}$) and must be greater than the empty curb weight (`Box 38 Net Mass` per unit). |
| **VEH-04** | **Vehicle Technical Specifications** (Seating Capacity) ↔ **Box 33 (`HS 8702` vs. `HS 8703`)** | Motor vehicles designed for the transport of **10 or more persons (including the driver)** must be classified under **HS 8702** (`BUS / VAN`), whereas passenger vehicles for **fewer than 10 persons** must be classified under **HS 8703**. |

---

## 2. Valuation, Tax Calculation, and Regulatory Validation Rules

| Rule ID | Related Fields | Cross-Field Validation Logic |
| :--- | :--- | :--- |
| **VEH-05** | **Vehicle Brand / Make**, **Vehicle Model**, **Manufacturing / Model Year**, **Engine Power / Cylinder Capacity** ↔ **Box 42 / Valuation Note** | Customs Valuation Officers cross-check the vehicle's exact Make, Model, Model Year, Trim, and Cylinder Capacity/Power against the official **GDCE Vehicle Valuation Database**. |
| **VEH-06** | **Chassis Number / VIN (17-character)** Uniqueness ↔ **GDCE & MPWT National Registry** | Each **Chassis Number / VIN (17-character)** must be unique within the declaration and must not duplicate a VIN already cleared for home use (`IM 4`) in the national customs database. |
| **VEH-07** | **Steering Wheel Position** ↔ **Prohibited & Restricted Goods Rules** | Selecting `RHD` (Right-Hand Drive) for a standard road vehicle triggers a compliance block unless an authorized government exemption code and permit are attached in **Box 37** and **Box 44 / Attached Document**. |

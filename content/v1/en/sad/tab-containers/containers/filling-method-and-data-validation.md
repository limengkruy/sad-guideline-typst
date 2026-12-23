This document specifies the data entry methods, formatting standards, and automated ASYCUDA World validation checks for every field in the **SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)** section.

---

## 1. Declaration & Assessment Header Fields (Read-Only / Auto-Populated)

### Customs Office Code
- **Format:** 5-to-7 character alphanumeric code (e.g., `KHKOS`, `KHPNH`, `KHPAP`).
- **Validation:** Auto-populated from **SAD Box A**.

### Customs Office Name
- **Format:** Text string (e.g., `Sihanoukville Autonomous Port Customs Branch`).
- **Validation:** Auto-populated from the GDCE office directory.

### Model of Declaration
- **Format:** 2-to-3 uppercase letters (`IM`, `EX`).
- **Validation:** Auto-populated from **SAD Box 1 (Sub-box 1)**.

### General Regime
- **Format:** 1 numeric digit (`4`, `1`, `5`, `7`, `8`).
- **Validation:** Auto-populated from **SAD Box 1 (Sub-box 2)**.

### Registration Year
- **Format:** 4-digit integer (`YYYY`, e.g., `2026`).
- **Validation:** System-generated upon SAD registration.

### Registration Serial
- **Format:** Single uppercase letter (`C`).
- **Validation:** System-generated upon SAD registration.

### Registration Number
- **Format:** Positive integer (e.g., `45812`).
- **Validation:** System-generated sequential `C-Number`.

### Registration Date
- **Format:** `DD/MM/YYYY` (e.g., `15/10/2026`).
- **Validation:** System-generated upon SAD registration.

### Declarant Reference Year
- **Format:** 4-digit integer (`YYYY`, e.g., `2026`).
- **Validation:** Auto-populated from **SAD Box 7**.

### Declarant Reference Number
- **Format:** Alphanumeric string (e.g., `IMP-KOS-2026-0842`).
- **Validation:** Auto-populated from **SAD Box 7**.

### Assessment Year
- **Format:** 4-digit integer (`YYYY`, e.g., `2026`).
- **Validation:** System-generated upon SAD assessment.

### Assessment Serial
- **Format:** Single uppercase letter (`A`).
- **Validation:** System-generated upon SAD assessment.

### Assessment Number
- **Format:** Positive integer (e.g., `45790`).
- **Validation:** System-generated sequential `A-Number`.

### Post Entry Amendment Number
- **Format:** Non-negative integer (`0`, `1`, `2`, ...).
- **Validation:** System-generated (`0` for original assessment).

### Assessment Date
- **Format:** `DD/MM/YYYY` (e.g., `15/10/2026`).
- **Validation:** System-generated upon SAD assessment.

### Number of Items
- **Format:** Positive integer (`>= 1`).
- **Validation:** Auto-populated from **SAD Box 5**.

### Declarant Code
- **Format:** Alphanumeric broker ID (e.g., `CB-0142`).
- **Validation:** Auto-populated from **SAD Box 14**.

### Declarant Name
- **Format:** Registered broker/declarant legal name.
- **Validation:** Auto-populated from **SAD Box 14**.

---

## 2. Container Data Entry Fields & Grid Validation

### Item Number
- **How to Fill:** Enter the integer item number (`1` up to **Number of Items**) corresponding to the commodity item in **SAD Box 32** loaded in this container. If multiple SAD items are consolidated inside the same container, enter `0` (shared across items) or create separate container allocation rows per item according to the manifest structure.
- **Validation Rule:** Must be an integer between `0` and **Number of Items**.

### Container Identification Number
- **How to Fill:** Enter the 11-character **ISO 6346** container number in uppercase without spaces, hyphens, or slashes (e.g., `MSKU4589123`, `CMAU7612340`, `OOLU8891205`).
  - **Characters 1–3:** 3-letter BIC Owner Prefix (e.g., `MSK`, `CMA`, `OOL`, `COS`).
  - **Character 4:** Equipment Category Identifier (`U` for freight containers, `J` for detachable equipment, `Z` for trailers/chassis).
  - **Characters 5–10:** 6-digit registration serial number (pad with leading zeros if needed).
  - **Character 11:** 1-digit ISO 6346 Modulo-11 check digit.
- **Validation Rule:** ASYCUDA World validates the 11-character pattern (`^[A-Z]{4}[0-9]{7}$`), runs the ISO 6346 Modulo-11 check-digit algorithm (issuing a warning or error if the check digit is invalid), and cross-checks the container number against the electronic Bill of Lading (`e-Manifest`).

### Number of Packages in Container
- **How to Fill:** Enter the exact whole number (integer `> 0`) of outer packages loaded in this container.
- **Validation Rule:** Must be a positive integer. The sum of **Number of Packages in Container** across all containers must equal **SAD Box 6 (`Total Packages`)**.

### Package Type Code
- **How to Fill:** Select the 2-character UN/ECE Recommendation 21 package code from the dropdown list (e.g., `CT` = Carton, `PK` = Package, `PL` = Pallet, `BG` = Bag, `DR` = Drum, `CR` = Crate).
- **Validation Rule:** Must match a valid UN/ECE Rec 21 package code in the ASYCUDA World reference table and correspond to the package type declared in **SAD Box 31**.

### Container Size & Type Code
- **How to Fill:** Select the container size and type code from the dropdown list (e.g., `20GP` / `22G1` for 20-foot standard dry container; `40GP` / `42G1` for 40-foot standard dry container; `40HC` / `45G1` for 40-foot High Cube; `40RF` / `45R1` for 40-foot Refrigerated Reefer).
- **Validation Rule:** Must exist in the ASYCUDA World ISO container type reference table. Directly determines the **Container Scanning Fee (`SCF`)** rate (`20'` vs. `40'`/`45'`).

### Container Load Indicator (FCL/LCL)
- **How to Fill:** Select the loading status indicator from the dropdown list (e.g., `FCL` for Full Container Load - single consignee; `LCL` for Less than Container Load - consolidated cargo; or ASYCUDA fractional status codes `1/1`, `1/2`).
- **Validation Rule:** Must match a valid load status indicator.

### Container Cargo Description
- **How to Fill:** Enter a concise commercial description of the goods loaded inside this container (up to 50–100 characters, e.g., `GLAZED PORCELAIN FLOOR TILES`, `FRESH MANGOES IN VENTILATED CARTONS`).
- **Validation Rule:** Must be non-empty text consistent with **SAD Box 31**.

### Container Tare Weight (kg)
- **How to Fill:** Enter the empty container tare weight in kilograms (`kg`, e.g., `2250` for a 20GP container, `3750` for a 40GP container, `3900` for a 40HC container, `4480` for a 40RF reefer container).
- **Validation Rule:** Numeric value `> 0` (typically between `1,800 kg` and `5,500 kg` depending on ISO container size/type).

### Container Gross Weight (kg)
- **How to Fill:** Enter the total gross weight in kilograms (`kg`) of the container plus its loaded cargo (`Tare Weight + Cargo Gross Mass`, or cargo gross mass as specified on the B/L and VGM certificate).
- **Validation Rule:** Must be a positive number greater than **Container Tare Weight (kg)** (`gross-weight > empty-weight`) and within the container's maximum permissible payload (`CSC Gross Max`).

### Declared Containers Grid
- **How to Fill:** After completing the fields for a container, click **Add** (or upload via XML/Excel template) to append the record to the **Declared Containers Grid** (`container-list`).
- **Validation Rule:** Contains the array of all container objects (`item-number`, `container-no`, `numbers-of-packages`, `package-type`, `container-type`, `empty-full-indicator`, `goods`, `empty-weight`, `gross-weight`).

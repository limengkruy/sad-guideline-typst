Declarants and customs brokers must complete the seven fields in **31 - Packages and Description of Goods** for each item line by cross-referencing the Commercial Invoice, Packing List, Bill of Lading / Air Waybill, and technical product specifications:

### Marks and Numbers of Packages (Line 1)

- **Entry Method:** Manual text entry.
- **Data Type and Format:** Uppercase alphanumeric string (`text`). Enter the exact shipping marks, consignee marks, or carton number ranges printed on the outer packages as shown on the Bill of Lading and Packing List (for example, `"CAMBODIA GARMENT CO. / C/NO. 1-850"`). If the packages have no markings, enter `"N/M"` or `"NO MARKS"`.

### Marks and Numbers / Container Nos. (Line 2)

- **Entry Method:** Manual text entry (or populated in conjunction with the **Containers** tab).
- **Data Type and Format:** Uppercase alphanumeric string (`text`). For containerized cargo (**19 - Ctr.** = `1`), enter the 11-character ISO 6346 container number(s) (`4 letters + 7 digits`, such as `"SITU2849102 / 40HQ"`) or additional package/pallet markings.

### Number of Packages

- **Entry Method:** Manual numeric entry.
- **Data Type and Format:** Non-negative integer (`number`).
- **Allocation Rule:** Enter the exact number of outer shipping packages containing this commodity item. If multiple commodity items are packed together inside the same physical carton or crate, enter the package count on the primary item line and enter `0` on the subsequent item lines sharing that carton (noting `"PACKED TOGETHER WITH ITEM 1"` in the marks/description) so the sum of **Number of Packages** across all items equals **6 - Total Packages**.

### Kind of Packages Code

- **Entry Method:** Select from the ASYCUDA World package type dropdown list or enter the 2-character code manually.
- **Data Type and Format:** 2-character uppercase code (`text`) from UN/ECE Recommendation No. 21 (such as `"CT"` for Carton, `"PK"` for Package, `"BG"` for Bag, `"PX"` for Pallet, `"DR"` for Drum, `"CR"` for Crate, or `"NE"` for Unpacked/Bulk).

### Kind of Packages Name

- **Entry Method:** Auto-populated and read-only in ASYCUDA World based on **Kind of Packages Code** (for example, `"Carton"`, `"Package"`, `"Bag"`).
- **Data Type and Format:** Text string (`text`).

### HS Tariff Description

- **Entry Method:** Auto-populated and read-only in ASYCUDA World when the 8-digit AHTN code is entered in **33 - Commodity Code**.
- **Data Type and Format:** Text string (`text`) displaying the official tariff heading/subheading text.

### Commercial Description of Goods

- **Entry Method:** Manual text entry by the declarant or customs broker.
- **Data Type and Format:** Detailed text string (`text`). Do **not** merely repeat the generic **HS Tariff Description** (such as `"Other"`). Instead, provide the complete commercial and technical description from the Commercial Invoice and Packing List, including:
  - **Product name and commercial function** (e.g., `"SPLIT SYSTEM AIR CONDITIONER"`);
  - **Brand and model/part number** (e.g., `"BRAND: DAIKIN, MODEL: FTKC25TVMV"`);
  - **Technical specifications, capacity, composition, or grade** (e.g., `"9,000 BTU/H, R32 REFRIGERANT, 220V"` or `"100% DYED WOVEN POLYESTER FABRIC, WIDTH 58 INCHES, 150 GSM"`); and
  - **Quantity of inner retail units** (e.g., `"200 SETS"` or `"15,000 YARDS"`).
- **Pre-Submission Verification:** Verify that the sum of **Number of Packages** across all items equals **6 - Total Packages**, that container numbers match the **Containers** tab (`tab-containers`), and that **Commercial Description of Goods** is specific enough to justify the tariff code in **33 - Commodity Code** and customs value in **46 - Customs Value**.

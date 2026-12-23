Because **Country of Origin Name** is system-populated from item-level data, declarants control its value by accurately completing **34 - Country of Origin Code** for every item in the SAD:

### Country of Origin Name

- **Entry Method:** Auto-populated and read-only in the ASYCUDA World electronic declaration screen.
- **Data Type and Format:** Uppercase English text string (`text`) representing the official country name mapped to the ISO 3166-1 alpha-2 code in **34 - Country of Origin Code** (for example, `"CHINA"`, `"VIETNAM"`, `"THAILAND"`, `"JAPAN"`, `"CAMBODIA"`), or the system keyword `"VARIOUS"` when two or more distinct origin codes are declared across the item segments.
- **Origin Determination Rules:**
  - **Preferential Origin:** When claiming preferential tariff treatment in **36 - Preference** (such as `ATIGA`, `ACFTA`, `AKFTA`, `AJCEP`, `CCFTA`, `CKFTA`, or `RCEP`), the country of origin must satisfy the applicable Rules of Origin (wholly obtained or substantial transformation / Regional Value Content / Change in Tariff Classification) and be certified by a valid Certificate of Origin (`Form D`, `Form E`, `Form AK`, etc.).
  - **Non-Preferential Origin:** For standard Most-Favoured-Nation (`MFN`) imports or outright exports (`EX 1`), the country of origin is the country where the goods were wholly produced or underwent their last substantial manufacturing transformation.
- **Pre-Submission Verification:** Review **Country of Origin Name** in Box 16 after entering all item segments. If a shipment is supposed to originate entirely from a single country under one Certificate of Origin but Box 16 displays `"VARIOUS"`, inspect each item's **34 - Country of Origin Code** to find and correct the mistyped item origin.

### Step-by-Step Filling Method

1. **Verify Transport & Packing Documents:**
   - Check the gross weight stated on the Bill of Lading (B/L), Air Waybill (AWB), Road Consignment Note, and Packing List.
   - If the weight on the commercial documents is expressed in **metric tons (`MT` / `t`)**, **grams (`g`)**, or **pounds (`lb`)**, convert it accurately into **kilograms (`kg`)** before entry:
     - $1\text{ metric ton (MT)} = 1,000\text{ kg}$
     - $1\text{ pound (lb)} \approx 0.453592\text{ kg}$
2. **Enter Gross Mass (kg):**
   - Type the numeric value in kilograms into **Gross Mass (kg)** without thousand separators or unit symbols (e.g., enter `12500.5` rather than `12,500.50 kg`).
   - Verify that the entered **Gross Mass (kg)** is greater than or equal to **Net Mass (kg)** in Box 38.

### Data Validation Rules

| Sub-field Title | Data Type | Format / Precision | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Gross Mass (kg)** | `number` | Positive decimal number (`> 0`), up to 3 decimal places | Must be strictly greater than `0` (`> 0`). Must be greater than or equal to **Net Mass (kg)** declared in Box 38 (`Box 35 >= Box 38`). |

## How ASYCUDA World Calculates Box 46

### Dutiable Customs Value (KHR)

Because **Dutiable Customs Value (KHR)** is a system-calculated field, declarants ensure its accuracy by properly completing its upstream valuation inputs:

1. **Step 1 - Verify Header Currency and Exchange Rate (Boxes 22 & 23):**
   - Confirm that the foreign currency code in Box 22 (`Invoice Currency Code`, e.g., `USD`) matches the commercial invoice and that Box 23 (`Exchange Rate`, e.g., `4100`) displays the official GDCE exchange rate in effect on the date of SAD registration.
2. **Step 2 - Verify Incoterms and Valuation Note (Box 20 & `tab-valuation-note`):**
   - Check Box 20 (`Incoterms Code`, e.g., `FOB`, `CIF`, `EXW`, `CFR`).
   - If the invoice is `FOB` or `EXW` on an import declaration, enter the external freight, insurance, and any other dutiable additions in the **Valuation Note** (`tab-valuation-note`) so ASYCUDA World apportions those costs across each item line.
3. **Step 3 - Enter Item Commercial Price in Box 42:**
   - Enter the item's invoice price in foreign currency in Box 42 (`Item Commercial Price (Foreign Currency)`).
4. **Step 4 - Verify System Calculation in Box 46:**
   - Trigger the ASYCUDA World valuation calculation (`Check` / `Calculate`). The system applies the formula:
     $$\text{Dutiable Customs Value (KHR)} = \left( \text{Item Invoice Value in KHR} \times \text{Adjustment Factor (Box 45)} \right) + \text{Apportioned Freight (KHR)} + \text{Apportioned Insurance (KHR)} + \text{Other Additions (KHR)} - \text{Allowable Deductions (KHR)}$$
   - Verify that the resulting whole-number `KHR` amount displayed in **Dutiable Customs Value (KHR)** matches your pre-lodgement CIF/FOB calculation worksheet.

## Data Format and Technical Validation Rules

| Attribute | Specification |
| :--- | :--- |
| **Field Label (EN)** | `Dutiable Customs Value (KHR)` |
| **Field Label (KH)** | `តម្លៃគិតពន្ធគយ / តម្លៃស្ថិតិ (គិតជារៀល)` |
| **Data Type** | Positive numeric value (`number`, rounded to integer `KHR` in standard ASYCUDA assessment) |
| **Currency Unit** | Always **Khmer Riel (`KHR`)** |
| **Minimum Value** | Must be strictly greater than zero (`> 0`) |
| **Entry Mode** | System-calculated and auto-populated from Box 42, Box 23, Box 45, and `tab-valuation-note` |

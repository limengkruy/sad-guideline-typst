### Step-by-Step Filling Method

1. **Verify Commercial Invoice Line Amounts:**
   - Check the extended line total ($\text{Unit Price} \times \text{Quantity}$) for the item on the Commercial Invoice in the currency declared in Box 22 (`Invoice Currency Code (Sub-box 1)`).
2. **Enter Item Commercial Price (Foreign Currency):**
   - Enter the numeric amount (up to 2 decimal places, using `.` as the decimal separator and no thousand separators or currency symbols) in **Item Commercial Price (Foreign Currency)** on the SAD Item Segment or via the **Valuation Note (`tab-valuation-note`)** Item tab.
   - Verify that after entering all item lines on the SAD, the sum of Box 42 across all items equals Box 22 (`Total Commercial Invoice Amount (Sub-box 2)`).

### Data Validation Rules

| Sub-field Title | Data Type | Format / Precision | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Item Commercial Price (Foreign Currency)** | `number` | Positive decimal number (`> 0`), up to 2 decimal places | Must be strictly greater than `0` (`> 0`). The sum of **Item Commercial Price (Foreign Currency)** across all items must equal `Total Commercial Invoice Amount (Sub-box 2)` in Box 22. |

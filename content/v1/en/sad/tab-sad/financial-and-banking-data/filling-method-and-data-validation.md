### Step-by-Step Filling Method

1. **Bank Code & Bank Name:**
   - Select the commercial bank code from the ASYCUDA World bank reference list (`F9`) in **Bank Code** (e.g., `ABA`, `ACLB`, `CANB`, `FTB`, `JTRB`, `MAYB`).
   - Verify that **Bank Name** auto-populates with the official registered name of the commercial bank.
2. **Terms of Payment Code & Payment Terms Description:**
   - Select the numeric payment method code in **Terms of Payment Code** (e.g., `1` for Letter of Credit `L/C`, `2` for Telegraphic Transfer `T/T`, `3` for Cash, `4` for Documentary Collection `D/P` or `D/A`).
   - Confirm that **Payment Terms Description** displays the corresponding payment method text.
3. **Bank Branch Code:**
   - Enter or select the branch code in **Bank Branch Code** (e.g., `001` for Head Office / Main Branch) if applicable.
4. **Bank File / L/C Reference:**
   - Type the exact Letter of Credit (`L/C`) reference number, bank remittance slip number, or bank guarantee reference in **Bank File / L/C Reference** (e.g., `LC-2026-004892` or `TT-ABA-202609184`).

### Data Validation Rules

| Sub-field Title | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Bank Code** | `text` | 2 to 10 alphanumeric characters | Must exist in the active ASYCUDA World Bank Reference Table (`BNK.TAB`) when entered. |
| **Terms of Payment Code** | `number` | 1 to 2 digits (`1`–`99`) | Must match a valid numeric payment terms code in the ASYCUDA World reference table. |
| **Payment Terms Description** | `text` | Up to 35 characters | Auto-populated from the payment terms table or entered as descriptive text. |
| **Bank Name** | `text` | Up to 50 characters | Auto-populated from the Bank Reference Table (`BNK.TAB`). |
| **Bank Branch Code** | `text` | Up to 10 alphanumeric characters | Optional/conditional branch identifier associated with the selected **Bank Code**. |
| **Bank File / L/C Reference** | `text` | Up to 35 alphanumeric characters | Free-text reference string (`A-Z`, `0-9`, `-`, `/`). Required when payment is by Letter of Credit (`L/C`). |

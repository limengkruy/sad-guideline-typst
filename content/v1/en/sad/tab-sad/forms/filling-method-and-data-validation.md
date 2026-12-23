In the ASYCUDA World electronic declaration interface, the values in **3 - Forms** are computed automatically as the declarant adds or deletes item segments. Understanding the underlying calculation logic and validation rules allows users to verify that the declaration structure matches their commercial documents before registration.

### Current Form Page (Sub-box 1)

- **Entry Method:** System-calculated and read-only in electronic declarations.
- **Data Type and Format:** Positive integer (`number`). On the primary SAD header page, this value is always `1`. On subsequent continuation sheets, the value increments sequentially (`2`, `3`, `4`, etc.) up to the value of **Total Form Pages (Sub-box 2)**.
- **Validation Rules:** Must be a whole number greater than or equal to `1` and less than or equal to **Total Form Pages (Sub-box 2)**.

### Total Form Pages (Sub-box 2)

- **Entry Method:** System-calculated and read-only in electronic declarations based on the number of commodity items declared in **5 - Items**.
- **Data Type and Format:** Positive integer (`number`) greater than or equal to `1`.
- **Calculation and Business Logic:** Under standard SAD layout rules (Prakas No. 1447 MEF.BK, Appendix A), the primary SAD form accommodates 1 item, and each continuation sheet accommodates up to 3 additional items. Accordingly, a single-item declaration has `1` total form page, a declaration with 2 to 4 items has `2` total form pages, a declaration with 5 to 7 items has `3` total form pages, and so forth (`1 + ceil((Items - 1) / 3)`).
- **Pre-Submission Verification:** Before registering the declaration, review **Total Form Pages (Sub-box 2)** alongside **5 - Items** to ensure no blank or unintended trailing item lines were created during data entry.

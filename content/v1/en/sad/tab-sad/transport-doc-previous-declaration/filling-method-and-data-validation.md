### Step-by-Step Filling Method

1. **Transport Document / Previous Declaration No.:**
   - **For Direct Arrival/Departure (Previous Regime `00` in Box 37):** Enter or select from the manifest lookup list the exact **Bill of Lading (`B/L`)** or **Air Waybill (`AWB`)** number as registered by the carrier/shipping agent in the ASYCUDA World Cargo Manifest module (e.g., `SITGSHV2604891` or `160-84920175`).
   - **For Ex-Warehouse or Suspense Regime Discharge (Previous Regime `71`, `51`, `52`, `21` in Box 37):** Enter the full registration reference of the preceding SAD (Office Code + Year + Series + Registration Number, e.g., `KHSHV 2025 I 14520`).
2. **Transport Document Issue Date:**
   - Enter the issuance date of the B/L, AWB, or previous SAD in `DD/MM/YYYY` format (e.g., `15/10/2026`).
3. **Split / Line Indicator (S/L):**
   - Leave blank `""` for a full single-shipment manifest write-off.
   - Enter the item line number (e.g., `1`, `2`) when writing off a specific item line of a previous SAD, or the manifest split indicator when clearing a split Bill of Lading.

### Data Validation Rules

| Sub-field Title | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Transport Document / Previous Declaration No.** | `text` | 1 to 35 alphanumeric characters | Must match an active, unexhausted waybill in the ASYCUDA World Cargo Manifest module (when Previous Regime = `00`) or an assessed/registered previous SAD in the suspense regime ledger (when Previous Regime $\ne$ `00`). |
| **Transport Document Issue Date** | `text` | Date (`DD/MM/YYYY`) | Must be a valid calendar date on or before the SAD registration date. |
| **Split / Line Indicator (S/L)** | `text` | 0 to 5 alphanumeric characters | Validated against the manifest split record or the item line count of the referenced previous SAD. |

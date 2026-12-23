## Step-by-Step Filling Guide

### Tariff Preference Code

1. **Verify FTA Tariff Schedule Advantage**: Before entering a code, check the current Cambodia Customs Tariff Book for the 8-digit AHTN code declared in **Box 33** to confirm that the preferential tariff rate under the target FTA is actually lower than the standard MFN rate (and that the HS code is not on the Cambodia Exclusion List / General Exception List for that agreement).
2. **Select Agreement Code from Reference Table**: In the item segment of the SAD, navigate to **Box 36 (Tariff Preference)** and select the valid uppercase agreement code from the ASYCUDA World reference list (for example, `ATIGA`, `ACFTA`, `RCEP`, `CCFTA`, `CKFTA`, `AKFTA`, `AJCEP`, `AIFTA`, `AANZFTA`, `AHKFTA`).
3. **Leave Blank for Normal MFN Rate**: If no preferential tariff rate is claimed for the item line, leave the field completely blank (`""`).
4. **Verify Tax Assessment Recalculation**: After entering the code, verify in **Box 47 (Calculation of Taxes)** that the customs duty (`CD`) tax base and rate reflect the preferential schedule rate and that the supporting C/O reference is attached to the item line in the **Attached Document** tab.

---

## Data Validation Rules

| Validation Rule | System Check in ASYCUDA World | Error / Rejection Behavior |
| :--- | :--- | :--- |
| **Reference Table Lookup** | If non-empty, the string entered in `Tariff Preference Code` must exist in the active GDCE Preferential Tariff Agreement master table and be valid on the SAD registration date. | Hard rejection: `"Invalid Tariff Preference Code"` if an unrecognized code or typo (e.g., `FORM-E` instead of `ACFTA`) is entered. |
| **HS Tariff Schedule Mapping** | The system checks whether the 8-digit HS code in **Box 33** has an active preferential rate entry under the selected agreement code. | If the commodity is excluded from tariff concessions under that FTA, the system retains the MFN rate or flags a warning/error. |
| **Formatting Discipline** | Uppercase alphanumeric string (`A-Z`, `0-9`) without leading/trailing spaces or punctuation. | Whitespace or invalid characters cause reference lookup failure. |

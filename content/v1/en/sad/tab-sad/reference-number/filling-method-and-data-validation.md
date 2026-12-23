Declarants and customs brokers should complete **7 - Declarant's Reference** using a consistent internal numbering convention:

### Declarant Reference Year

- **Entry Method:** Auto-populated by the ASYCUDA World system with the current calendar year, or entered manually.
- **Data Type and Format:** 4-digit integer year (`number` in `YYYY` format, such as `2025` or `2026`).
- **Validation Rules:** Must be a valid 4-digit calendar year corresponding to the year in which the declaration file is prepared and lodged.

### Declarant Reference Number

- **Entry Method:** Manual alphanumeric entry by the declarant or customs broker.
- **Data Type and Format:** Text string (`text`) containing uppercase letters, digits, hyphens, or slashes (for example, `"IMP-2026-00145"` or `"JOB/PNH/0892"`). Avoid leading or trailing spaces and special control characters.
- **Uniqueness Constraint:** Within ASYCUDA World, **Declarant Reference Number** must be unique for a given declarant (**14 - Declarant/Representative**) and **Declarant Reference Year**. Attempting to register or store a new declaration with a **Declarant Reference Number** already used by the same declarant in the same year will result in a duplicate reference error.
- **Pre-Submission Verification:** Verify that the **Declarant Reference Number** matches the internal job file or commercial invoice log before storing or registering the SAD.

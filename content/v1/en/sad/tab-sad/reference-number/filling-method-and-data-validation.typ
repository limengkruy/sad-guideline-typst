Declarants and customs brokers should complete #strong[7 - Declarant's Reference] using a consistent internal numbering convention:

=== Declarant Reference Year
- #strong[Entry Method:] Auto-populated by the ASYCUDA World system with the current calendar year, or entered manually.
- #strong[Data Type and Format:] 4-digit integer year (`number` in `YYYY` format, such as `2025` or `2026`).
- #strong[Validation Rules:] Must be a valid 4-digit calendar year corresponding to the year in which the declaration file is prepared and lodged.

=== Declarant Reference Number
- #strong[Entry Method:] Manual alphanumeric entry by the declarant or customs broker.
- #strong[Data Type and Format:] Text string (`text`) containing uppercase letters, digits, hyphens, or slashes (for example, `"IMP-2026-00145"` or `"JOB/PNH/0892"`). Avoid leading or trailing spaces and special control characters.
- #strong[Uniqueness Constraint:] Within ASYCUDA World, #strong[Declarant Reference Number] must be unique for a given declarant (#strong[14 - Declarant/Representative]) and #strong[Declarant Reference Year]. Attempting to register or store a new declaration with a #strong[Declarant Reference Number] already used by the same declarant in the same year will result in a duplicate reference error.
- #strong[Pre-Submission Verification:] Verify that the #strong[Declarant Reference Number] matches the internal job file or commercial invoice log before storing or registering the SAD.

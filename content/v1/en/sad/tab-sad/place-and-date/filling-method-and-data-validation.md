## Step-by-Step Filling Guide

### Place and Date of Declaration

1. Verify the auto-populated submission date (or enter the place and date in `DD/MM/YYYY` format, e.g., `"PHNOM PENH, 22/10/2026"` or `"22/10/2026"`).
2. Ensure the date matches the date on which the SAD is validated and registered in **Box A**.

### Authorized Declarant / Broker Signatory Name

1. Verify or enter in uppercase letters the full legal name (and GDCE declarant card number if applicable) of the accredited signatory (e.g., `"SOK CHANDARA (BROKER CARD #0142)"`).
2. Confirm that the signatory is an authorized representative of the Declarant company declared in **Box 14 (`Declarant/Representative`)**.

### Declarant Telephone Number

1. Enter the direct mobile or office contact number of the declarant signatory (e.g., `"+855 12 345 678"` or `"012 345 678"`).

### Declarant ASYCUDA Username

1. Verify that `Declarant ASYCUDA Username` automatically displays your personal logged-in ASYCUDA World user ID (e.g., `"BRK_CHANDARA01"`). Do not attempt to alter this system-locked field.

---

## Data Validation Rules

| Sub-Field | System Validation Check | Error / Rejection Behavior |
| :--- | :--- | :--- |
| **`Place and Date of Declaration`** | Must be non-empty and contain a valid current lodgement date (`DD/MM/YYYY`). | Blocks registration if blank or invalid. |
| **`Authorized Declarant / Broker Signatory Name`** | Must be non-empty and correspond to an authorized signatory of the **Box 14** declarant. | Rejects SAD if left blank. |
| **`Declarant Telephone Number`** | Must be a non-empty valid telephone string (`7–15` digits/characters). | Blocks validation if omitted. |
| **`Declarant ASYCUDA Username`** | Must match the active authenticated ASYCUDA World session user and be linked in the GDCE security profile to the Declarant code in **Box 14**. | **Hard Security Check**: An ASYCUDA user account linked to Broker A cannot register a SAD declaring Broker B in **Box 14**. |

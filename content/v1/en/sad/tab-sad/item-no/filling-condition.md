The completion behavior of **Item Number** in Box `32 - Item Number` is automatic and mandatory for every commodity item declared on a Single Administrative Document.

| Field Title | Requirement Status | Population Method | Applicable Procedures & Conditions |
|---|---|---|---|
| **Item Number** | Mandatory (M) | Auto-populated / Read-only | Automatically assigned by ASYCUDA World as a sequential positive integer (`1, 2, 3...`) for every commodity line across all import (`IM`), export (`EX`), and transit (`IM 8` / `TT`) declarations. |

Declarants cannot leave **Item Number** blank or edit its number manually on the SAD interface; the system manages the sequence automatically whenever item lines are added or removed.

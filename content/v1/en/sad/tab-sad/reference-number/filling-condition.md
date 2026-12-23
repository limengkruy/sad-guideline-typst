Both fields in **7 - Declarant's Reference** are required in the ASYCUDA World workflow to store, identify, and register a declaration across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) procedures.

| Field Title | Requirement Status | Population Method | Applicable Procedures & Conditions |
|---|---|---|---|
| **Declarant Reference Year** | Mandatory (M) | Auto-populated / Manual entry | Automatically defaults to the current 4-digit calendar year (`YYYY`) in ASYCUDA World when a new declaration is created (or entered manually / via XML upload). |
| **Declarant Reference Number** | Mandatory (M) | Manual entry | Entered manually by the declarant or customs broker to assign a unique internal dossier, invoice, or job tracking reference within the specified **Declarant Reference Year** for the declarant code in **14 - Declarant/Representative**. |

In ASYCUDA World, the combination of the declarant's identification code (**14 - Declarant/Representative**), **Declarant Reference Year**, and **Declarant Reference Number** serves as the unique key for saving a draft declaration on the server (`Store`) prior to official customs registration (`Register`).

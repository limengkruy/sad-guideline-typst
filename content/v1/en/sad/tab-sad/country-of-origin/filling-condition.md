**Country of Origin Name** in Box **16 - Country of Origin** is a mandatory header-level field across all import (`IM`), export (`EX`), and transit (`TT`/`TR`) declarations, and is populated automatically by the ASYCUDA World system.

| Field Title | Requirement Status | Population Method | Applicable Procedures & Conditions |
|---|---|---|---|
| **Country of Origin Name** | Mandatory (M) | Auto-populated / Read-only | Automatically populated by ASYCUDA World based on the 2-letter ISO country code(s) selected in **34 - Country of Origin Code** (`Box 34a`). Displays the single country name when all declared items share one origin, or `"VARIOUS"` when items have multiple different origins. |

Declarants do not manually type the country name into **Country of Origin Name** in the electronic SAD interface. Instead, users select the applicable 2-letter ISO country code in **34 - Country of Origin Code** for each commodity item (`1` through **5 - Items**), and the system automatically resolves and displays the corresponding header value in Box 16.

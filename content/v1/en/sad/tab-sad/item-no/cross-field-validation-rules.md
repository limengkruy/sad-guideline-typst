**Item Number** in Box `32 - Item Number` governs cross-field and cross-tab integrity across the entire SAD declaration:

1. **Reconciliation with `Box 5 - Items` (`Total Number of Items`):**
   - The highest **Item Number** in the declaration must equal the integer displayed in `Box 5 - Items`, and the total count of distinct item lines must equal `Box 5`.
2. **Relationship with `Box 3 - Forms` (`Current Form Page` / `Total Form Pages`):**
   - Each item's **Item Number** determines which SAD form page (main page or continuation sheet) displays that commodity line on the printed SAD.
3. **Referential Integrity with Item-Linked Tabs (`Attached Document`, `ASW Scanned Document`, `Vehicles`, `CVDS`, and `Write Off`):**
   - Every item-level record in **Attached Document**, **ASW Scanned Document** (`SAD - ASW Scanned Document - Item`), **Vehicles**, **CVDS**, and **Write Off** must reference a valid **Item Number** that exists in Box `32`. Referencing an **Item Number** greater than `Box 5` (for example, after an item line was deleted) will trigger a cross-field validation error.

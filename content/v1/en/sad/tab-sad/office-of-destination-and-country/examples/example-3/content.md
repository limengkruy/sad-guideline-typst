### Example 3: Standard Direct Import or Outright Export Without Transit (`example3.json`)

**Scenario:** An importer clears a consignment of consumer goods directly at Phnom Penh International Airport (`KHPNH`) under `IM 4` (`CPC 4000 000`). No transit procedure is involved.

- **Office of Destination Code:** `""`
- **Office of Destination Name:** `""`
- **Country of Destination Office Code:** `""`

**Why this is correct:** For all non-transit declarations (`IM 4`, `EX 1`, `IM 7`), Box 53 is not applicable and all three sub-fields must remain empty strings (`""`).

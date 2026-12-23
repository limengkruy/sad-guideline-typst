To keep the four country boxes in the SAD header clearly distinguished during data entry:

- #strong[Box 10 (`10 - Country of Last Consignment / First Destination`):] Identifies the last intermediate/shipping country from which goods arrived into Cambodia (imports) or the first foreign country to which goods are sent from Cambodia (exports).
- #strong[Box 11 (`11 - Trading/Production Country`):] Identifies the country where the commercial counterparty/invoicing company is domiciled.
- #strong[Box 15 (`15 - Country of Dispatch/Export`):] Identifies the country from which the goods were initially dispatched/exported to Cambodia (for imports) or `KH` (for exports).
- #strong[Box 16 / Box 34 (`Country of Origin`):] Identifies the country where the goods were wholly obtained, produced, or substantially transformed under customs rules of origin.

Note on source template inspection: In `sad-template.json`, the second placeholder of this box has the internal code `region-code` with the localized title #strong[Regional / State Code] (`កូដតំបន់រង`). In accordance with the project specification, human-readable documentation always refers to this field by its localized title (#strong[Regional / State Code] / `កូដតំបន់រង`), while machine-readable JSON examples preserve the exact template key `"region-code"`.

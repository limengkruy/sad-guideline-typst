**7 - Declarant's Reference** does not use an external GDCE reference code table or ISO lookup list because the reference number is defined internally by the declarant or customs brokerage firm.

However, as a recommended data-quality practice (Category C), many licensed customs brokers and traders structure **Declarant Reference Number** using a consistent internal pattern that makes files easy to trace during operations and Post-Clearance Audits:

| Recommended Pattern Segment | Example | Purpose |
|---|---|---|
| Regime or Direction Prefix | `IM-`, `EX-`, `TR-` | Identifies Import, Export, or Transit file series |
| Office or Branch Identifier | `PNH-`, `SHV-`, `BAV-` | Identifies the operating branch handling the clearance |
| Sequential Job / File Number | `00452` | Unique sequential dossier counter within **Declarant Reference Year** |
| **Combined Example** | `IM-SHV-00452` | Clear, self-explanatory internal reference |

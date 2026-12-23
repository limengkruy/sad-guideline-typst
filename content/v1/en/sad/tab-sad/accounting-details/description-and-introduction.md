## Purpose and Scope

**Box B (Accounting Details)** on the Single Administrative Document (SAD) in the **ASYCUDA World** system serves as the **declaration-level revenue accounting, tax assessment (`A-Number`), customs guarantee, and official payment receipt (`R-Number`) control block**, in accordance with **Prakas No. 1447 MEF.BK**, **Articles 35–42 of the Law on Customs (2007)**, and **Prakas No. 452 MEF.BK** on Customs Processing Fees.

Whereas **Box 47 (Calculation of Taxes)** computes itemized duties and taxes (`COP`, `SOP`, `VOP`, etc.) for each individual commodity line, **Box B** aggregates all item-level taxes across the entire SAD (including continuation sheets), adds declaration-level **Global Taxes and Fees** (such as the Customs Processing Fee `CPF` and container scanning fees), records any customs bank guarantee or security for suspense/transit regimes, and stamps the official **Assessment Number (`A-Number`)** and **Customs Receipt Number (`R-Number`)** once duties, taxes, and fees are paid via GDCE e-Payment or cash.

---

## Overview of the 13 Sub-Fields

### Manual Adjusted Tax Amount (KHR)

- **Data Type**: Numeric (`number`, in Khmer Riel `KHR`)
- **Function**: Records a manually adjusted duty or tax amount in `KHR` only when authorized by a specific customs regime or administrative assessment ruling (normally `0`).

### Mode of Payment

- **Data Type**: Text (`text`, e.g., `"E-PAYMENT"`, `"CASH"`, `"BANK GUARANTEE"`)
- **Function**: Displays the primary payment settlement method for the declaration's payable duties, taxes, and fees.

### Assessment Serial

- **Data Type**: 1-letter uppercase character (`text`, standard value `"A"`)
- **Function**: System-generated serial prefix identifying the official customs tax assessment sequence.

### Assessment Number

- **Data Type**: Sequential positive integer (`number`)
- **Function**: System-generated official customs Assessment Number assigned when the SAD passes documentary/physical verification and is formally assessed (`Assessed`).

### Post Entry Amendment Number

- **Data Type**: Integer (`number`, `0` for original assessment; `1`, `2`, etc. for post-entry amendments)
- **Function**: Tracks sequential post-clearance / post-entry amendments made to an already assessed SAD.

### Assessment Date

- **Data Type**: Date string (`text`, format `DD/MM/YYYY`)
- **Function**: System-generated date on which the SAD tax assessment (`A-Number`) was officially issued.

### Receipt Serial

- **Data Type**: 1-letter uppercase character (`text`, standard value `"R"`)
- **Function**: System-generated serial prefix identifying the official customs payment receipt sequence.

### Customs Receipt Number

- **Data Type**: Sequential positive integer (`number`)
- **Function**: System-generated official Customs Receipt Number issued upon verified settlement of all payable duties, taxes, and fees.

### Receipt Date

- **Data Type**: Date string (`text`, format `DD/MM/YYYY`)
- **Function**: System-generated date on which the official customs receipt (`R-Number`) was issued.

### Guarantee Amount (KHR)

- **Data Type**: Numeric (`number`, in Khmer Riel `KHR`)
- **Function**: Records the total monetary security / customs guarantee amount in `KHR` required to cover suspended duties and taxes under warehousing (`7100`), temporary admission (`5300`), inward processing (`5100`), or transit (`8000`) regimes.

### Guarantee Date

- **Data Type**: Date string (`text`, format `DD/MM/YYYY`)
- **Function**: Records the issuance or validity date of the customs bank guarantee or security instrument.

### Global Declaration Taxes & Fees (KHR)

- **Data Type**: Numeric (`number`, in Khmer Riel `KHR`)
- **Function**: System-calculated sum of declaration-level global fees and administrative charges (such as the Customs Processing Fee `CPF` and X-ray scanning fee under **Prakas No. 452 MEF.BK**).

### Total Declaration Duties & Taxes Payable (KHR)

- **Data Type**: Numeric (`number`, in Khmer Riel `KHR`)
- **Function**: System-calculated grand total of all item-level payable duties and taxes (from **Box 47** across all items) plus **Global Declaration Taxes & Fees (KHR)**, representing the exact total amount payable in Khmer Riel on the **Assessment Notice**.

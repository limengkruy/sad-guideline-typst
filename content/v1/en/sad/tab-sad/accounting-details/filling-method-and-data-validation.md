## Step-by-Step Operational Guide

### Manual Adjusted Tax Amount (KHR)

1. Leave as `0` for all standard commercial, QIP, warehousing, and transit declarations. Only enter a manual adjustment in `KHR` if explicitly instructed by a customs assessment ruling.

### Mode of Payment

1. Verify that `Mode of Payment` displays the intended settlement mode (e.g., `"E-PAYMENT"` for electronic tax settlement via partner banks, or `"BANK GUARANTEE"` for guaranteed suspense declarations).

### Assessment Serial

1. System-populated as `"A"` upon assessment. Do not edit manually.

### Assessment Number

1. System-populated with the sequential assessment number once the SAD is assessed (either automatically on Green Lane or by the customs examiner on Yellow/Red Lane). Use this `A-Number` (together with the Customs Office code and registration year) to initiate e-Payment.

### Post Entry Amendment Number

1. System-populated as `0` on initial assessment, or incremented automatically (`1`, `2`, ...) if a post-entry re-assessment is performed.

### Assessment Date

1. System-populated (`DD/MM/YYYY`) at the moment of assessment.

### Receipt Serial

1. System-populated as `"R"` once payment is confirmed.

### Customs Receipt Number

1. System-populated automatically in real time as soon as the importer/broker pays the `Total Declaration Duties & Taxes Payable (KHR)` through the GDCE e-Payment gateway (or customs cashier). Verify that `Customs Receipt Number` is populated before requesting cargo release.

### Receipt Date

1. System-populated (`DD/MM/YYYY`) when the official receipt is generated.

### Guarantee Amount (KHR)

1. For suspense and transit declarations (`5100`, `5300`, `7100`, `8000`), verify or enter the required guarantee amount in `KHR` (typically equal to 100% of the suspended duties and taxes calculated in **Box 47**). Enter `0` for standard duty-paid or outright exempt declarations.

### Guarantee Date

1. When `Guarantee Amount (KHR)` is greater than zero, enter the guarantee date in `DD/MM/YYYY` format (or leave `""` when no guarantee applies).

### Global Declaration Taxes & Fees (KHR)

1. Verify the system-calculated global declaration fee in `KHR` (e.g., standard Customs Processing Fee `CPF` and container scanning fee under **Prakas No. 452 MEF.BK**).

### Total Declaration Duties & Taxes Payable (KHR)

1. Verify that the grand total in `KHR` matches the sum of all payable item taxes (**Box 47** across all items) plus `Global Declaration Taxes & Fees (KHR)` and matches the **Assessment Notice** tab.

---

## Data Validation Rules

| Validation Check | ASYCUDA World System Rule | Error / Rejection Behavior |
| :--- | :--- | :--- |
| **Grand Total Reconciliation** | $\text{Total Declaration Duties \& Taxes Payable (KHR)} = \sum \text{Box 47 Payable Item Taxes} + \text{Global Declaration Taxes \& Fees (KHR)} + \text{Manual Adjusted Tax Amount (KHR)}$. | Automated accounting integrity check across all SAD items and the **Assessment Notice** tab. |
| **Date Ordering Rule** | `Registration Date (Box A)` $\le$ `Assessment Date (Box B)` $\le$ `Receipt Date (Box B)`. | Enforced automatically by the ASYCUDA World server clock. |
| **Release Prerequisite Check** | A Cargo Release Order / Container Exit Note cannot be generated unless `Customs Receipt Number` (`R-Number`) is issued (or a valid guarantee is registered for suspense regimes with zero cash payable). | Blocks container gate-out until `R-Number` is generated. |

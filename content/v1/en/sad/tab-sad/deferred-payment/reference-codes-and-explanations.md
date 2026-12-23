Box 48 (**48 - Deferred Payment**) does not use generic universal reference codes; instead, it references **company-specific account codes** registered in the ASYCUDA World Accounting Module (`ACC.TAB`).

### Types of Accounts Referenced in Box 48

| Account Category | Illustrative Code Pattern | Account Holder | Operational Mechanism |
| :--- | :--- | :--- | :--- |
| **Direct e-Payment (No Account in Box 48)** | `""` *(Left Blank)* | Any registered importer, exporter, or broker | Taxes and fees assessed on the SAD are paid per declaration through GDCE's electronic payment system (`e-Payment`) via partner commercial banks, generating a receipt in Box B. |
| **Prepayment Account (`Compte de prépaiement`)** | `PRE-KH00124588` | Importer, Exporter, or Licensed Customs Broker | Trader deposits funds in advance with customs/treasury; ASYCUDA World automatically deducts assessed duties, taxes, or processing fees from the prepaid balance upon SAD assessment. |
| **Deferred Payment / Credit Account (`Compte de crédit`)** | `DEF-AEO-2025-012` | Authorized Economic Operator (`AEO`) / Best Trader Group member | Backed by a standing bank guarantee lodged with GDCE; allows cargo release upon assessment with periodic consolidated settlement of the accrued duty liability within the authorized credit period. |

Box 48 (#strong[48 - Deferred Payment]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system identifies the registered #strong[Prepayment Account] (`Compte de prépaiement`) or authorized #strong[Deferred Duty Payment / Credit Account] (`Compte de crédit`) held by the importer, exporter, or customs broker with the General Department of Customs and Excise (GDCE) for the automated settlement or guaranteed deferment of assessed customs duties, taxes, and fees.

=== Sub-fields Overview
+ #strong[Deferred / Prepayment Account Reference] (`text`):
  - The unique alphanumeric account reference code registered in ASYCUDA World's accounting ledger (`ACC.TAB`) under the TIN of the importer/exporter (Box 8 / Box 2) or customs broker (Box 14), such as `PRE-KH00124588` (Prepayment Account) or `DEF-AEO-2025-012` (Authorized Economic Operator / Best Trader Deferred Credit Account).

=== Purpose and Operational Role
- #strong[Automated Account Debit at Assessment:] When a valid #strong[Deferred / Prepayment Account Reference] is declared in Box 48, ASYCUDA World checks that the account's available balance (or credit ceiling) is sufficient to cover the total payable duties, taxes, and fees assessed in Box 47 and automatically debits/encumbers the account upon SAD assessment.
- #strong[Trade Facilitation for AEO & Best Trader Members:] Enables Authorized Economic Operators (AEO) and Best Trader Incentive Program participants who have lodged a standing bank guarantee with GDCE to obtain immediate cargo release while settling accumulated duties periodically under Articles 39--41 of the Law on Customs.
- #strong[Distinction from Box 28 (`28 - Financial and Banking Data`):] Box 28 records commercial trade payments to the foreign supplier (`L/C` or `T/T`), whereas Box 48 records the domestic #strong[GDCE customs revenue prepayment or credit account] used to settle customs duties and taxes.

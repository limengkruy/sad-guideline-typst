== Purpose and Scope
#strong[Box 37 (Customs Procedure)] on the item segment of the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system defines the exact #strong[7-digit Customs Procedure Code (CPC)] governing the customs treatment, duty/tax assessment regime, suspense or exemption status, and prior procedure linkage for each declared commodity item, in accordance with #strong[Prakas No. 1447 MEF.BK] and the Revised Kyoto Convention standards.

Because #strong[Box 37] is the primary control driver of the ASYCUDA World taxation and accounting engine, the 7-digit combination declared here directly determines:

- Whether duties and taxes (`CD`, `ST`, `VAT`, `AT`, `ED`) are assessed as payable cash/e-payment, relieved under a statutory/investment exemption (state burden), or suspended under a guarantee/warehouse/inward processing regime in #strong[Box 47 (Calculation of Taxes)]\;
- Whether a bonded warehouse code is mandatory in #strong[Box 49 (Identification of Warehouse)]\;
- Whether a prior SAD registration number must be acquitted in #strong[Box 40 (Transport Document / Previous Declaration)]\; and
- What mandatory supporting licenses, Council for the Development of Cambodia (CDC) Qualified Investment Project (QIP) Master Lists, or MEF/GDCE exemption authorizations must be attached in #strong[Box 44 / Attached Document].

#divider()

== Sub-Field Structure
=== Extended Procedure Code (4-digit)
- #strong[Data Type]: 4-digit numeric string (`text`, e.g., `4000`, `4071`, `1000`, `3051`, `5100`, `7100`, `8000`)
- #strong[Structure]: Combines two 2-digit regime components (`[Requested Regime (2 digits)] + [Previous Regime (2 digits)]`):
  - #strong[Digits 1--2 (Requested Procedure)]: The customs regime being requested on the current declaration (e.g., `40` = Import for Home Consumption; `10` = Outright Permanent Export; `30`/`31` = Re-export; `51` = Temporary Admission for Inward Processing; `53` = Temporary Admission for Return in the Same State; `71` = Customs Bonded Warehousing; `80` = Customs Transit).
  - #strong[Digits 3--4 (Previous Procedure)]: The prior customs regime from which the goods are being discharged, or `00` if there is no preceding customs procedure (e.g., `4000` = direct import for home consumption with no prior regime; `4071` = import for home consumption ex-customs bonded warehouse `71`).

=== National Procedure Code (3-digit)
- #strong[Data Type]: 3-digit numeric string (`text`, e.g., `000`, `030`, `032`, `001`, `010`)
- #strong[Structure]: Specifies the national taxation, duty relief, or special incentive regime established under Cambodian law (such as `000` for normal duty and tax payment, `030`/`032` for Qualified Investment Project (QIP) exemptions approved by CDC/GDCE under the Law on Investment, or `001` for diplomatic relief under the Vienna Convention).

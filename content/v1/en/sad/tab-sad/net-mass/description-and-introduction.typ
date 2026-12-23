== Purpose and Scope
#strong[Box 38 (Net Mass (kg))] on the item segment of the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system records the #strong[exact net weight of the goods themselves in kilograms (`kg`)] for the specific commodity line item, #strong[excluding all outer and immediate packaging, wrapping materials, pallets, dunnage, and transport containers], in accordance with #strong[Prakas No. 1447 MEF.BK] and UN/CEFACT international trade data standards.

Whereas #strong[Box 35 (Gross Mass (kg))] captures the combined shipping weight of the goods plus their packaging for manifest write-off and logistics control, #strong[Box 38 (Net Mass (kg))] measures the pure physical mass of the commodity itself. This figure is essential for:

+ #strong[Specific Duty and Tax Calculation]: Computing weight-based specific customs duties, export duties, or excise taxes when the tariff schedule specifies a rate per kilogram;
+ #strong[Customs Valuation and Risk Selectivity]: Calculating the #strong[unit value per kilogram (`USD/kg`)] compared against the General Department of Customs and Excise (GDCE) Customs Valuation Database System (CVDS) reference price ranges;
+ #strong[Origin Quota and License Write-Off]: Deducting exact net weight balances from Certificates of Origin (Form D, Form E, Form RCEP, Form CCFTA), QIP Master Lists, and SPS/import permits; and
+ #strong[National Trade Statistics]: Compiling international merchandise trade statistics aligned with UN Comtrade standards.

#divider()

== Core Sub-Field Overview
=== Net Mass (kg)
- #strong[Data Type]: Positive numeric / decimal value (`number`, expressed in kilograms `kg`, up to 3 decimal places)
- #strong[Entry Method]: Enter manually the actual net weight of the goods for the specific item line as stated on the Commercial Invoice and Packing List.
- #strong[Fundamental Mathematical Rule]: For every item line on a SAD, `0 < Net Mass (kg) <= Gross Mass (kg)` (Box 38 must be strictly greater than zero and cannot exceed Box 35).

== Overview and Purpose
#strong[Box 39 (Quota)] is an item-level declaration segment in the Single Administrative Document (SAD) within the #strong[ASYCUDA World] system of the General Department of Customs and Excise of Cambodia (GDCE). It is used to declare the #strong[Quota Reference Code] when an imported or exported commodity item is subject to a quantitative tariff-rate quota (TRQ), a bilateral Free Trade Agreement (FTA) preferential quota, an approved investment/sector import quota, or a statutory export quota.

In international and Cambodian customs operations, tariff quotas allow a predetermined quantity or value of specific goods to be imported or exported at a reduced or zero rate of Customs Duty (`CD`), Special Tax (`ST`), or Export Duty (`ED`) during a defined validity period. Once the allocated quota ceiling is exhausted---or if the declarant does not hold a valid quota allocation---any additional imports or exports of that commodity are assessed at the standard Most-Favoured-Nation (MFN) or out-of-quota tariff rate.

== Structure of Box 39
Box 39 is located on the Goods Item segment of the SAD (adjacent to Box 37 Customs Procedure and Box 38 Net Mass) and contains a single data element:

=== Quota Reference Code
The #strong[Quota Reference Code] identifies the specific tariff quota order number, annual enterprise import quota allocation code, or bilateral FTA quota reference configured in the ASYCUDA World Quota Management Module. When entered, the system automatically checks the declarant's available quota balance (measured in net mass, supplementary units, or customs value) and deducts the declared item quantity upon customs registration and assessment.

== Operational Role in ASYCUDA World
+ #strong[Automated Quota Balance Write-Off:] When a valid #strong[Quota Reference Code] is entered in Box 39, ASYCUDA World links the SAD item line to the central tariff quota ledger, verifies that the quota period is active and sufficient balance remains, and automatically writes off the declared quantity from Box 38 (`Net Mass (kg)`) or Box 41 (`Supplementary Units`).
+ #strong[Preferential or In-Quota Tariff Calculation:] In conjunction with Box 33 (`Commodity Code (HS)`), Box 36 (`Tariff Preference`), and Box 37 (`Customs Procedure`), Box 39 instructs the ASYCUDA World tax calculation engine (Box 47) to apply the reduced in-quota tariff rate rather than the standard out-of-quota rate.
+ #strong[Regulatory Compliance for Restricted Commodities:] For commodities subject to national quantitative import ceilings---such as ozone-depleting substances/HFC refrigerants under the Montreal Protocol and Kigali Amendment managed by the Ministry of Environment, or specific agricultural/industrial tariff-rate quotas under bilateral FTAs---Box 39 ensures that imports do not exceed authorized national or enterprise-level limits.

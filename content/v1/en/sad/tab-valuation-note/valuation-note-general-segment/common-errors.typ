Below are the most frequent errors encountered when completing the #strong[SAD - Valuation Note - General Segment] in ASYCUDAWorld, their impact on customs clearance, and how to prevent them.

#divider()

== Error 1: Omitting External Freight or Insurance on `FOB` / `EXW` / `FCA` Declarations
- #strong[Symptom:] #strong[Incoterms Code] is `FOB` (e.g., `FOB SHANGHAI`), yet #strong[External Freight Amount (Foreign Currency)] and #strong[Insurance Premium Amount (Foreign Currency)] are left at `0.00`, causing #strong[Total CIF Customs Value in KHR] to equal only the `FOB` invoice value.
- #strong[Impact:] Under-valuation of the CIF tax base, immediate query by the Customs Verification Officer, reassessment of customs duty, Special Tax, and VAT, and potential administrative penalties under the Law on Customs.
- #strong[How to Fix:] Under `EXW`, `FCA`, `FAS`, or `FOB` terms, always declare the international freight from the Bill of Lading / freight invoice in #strong[External Freight Amount (Foreign Currency)] and the marine/air insurance premium in #strong[Insurance Premium Amount (Foreign Currency)] (or apply the statutory GDCE presumptive insurance calculation when uninsured).

#divider()

== Error 2: Double-Counting Freight and Insurance on a `CIF` Invoice
- #strong[Symptom:] The commercial invoice is already billed on a `CIF SIHANOUKVILLE PORT` basis (with freight and insurance included in the Box 22 invoice total), but the declarant also enters the freight and insurance amounts in #strong[External Freight Amount (Foreign Currency)] and #strong[Insurance Premium Amount (Foreign Currency)] on the Valuation Note.
- #strong[Impact:] The freight and insurance amounts are added a second time into #strong[Total Added Costs in KHR], inflating #strong[Total CIF Customs Value in KHR] and causing an overpayment of import duties and taxes.
- #strong[How to Fix:] When the commercial invoice total in Box 22 already includes freight and insurance under `CIF` or `CIP` terms, keep #strong[External Freight Amount (Foreign Currency)] and #strong[Insurance Premium Amount (Foreign Currency)] at `0.00` (unless separate unbilled surcharges apply), or declare the net `FOB` invoice value if freight and insurance are billed on separate invoices.

#divider()

== Error 3: Selecting Calculation Working Mode `0` When Expecting Automatic Header Apportionment
- #strong[Symptom:] A multi-item declaration has lump-sum ocean freight and insurance entered on the General Segment, but #strong[Calculation Working Mode] is left at `0`.
- #strong[Impact:] ASYCUDAWorld does not prorate the header-level costs across the individual items, resulting in a mismatch between #strong[Total CIF Customs Value in KHR] on the General Segment and the sum of #strong[Item CIF Customs Value in KHR] on the Item Segments.
- #strong[How to Fix:] Set #strong[Calculation Working Mode] to `1` (apportionment by value) or `2` (apportionment by weight/hybrid) whenever consignment-wide costs are entered on the General Segment for a multi-item declaration.

#divider()

== Error 4: Using the Invoice Currency Code for Freight Billed in a Different Currency
- #strong[Symptom:] The commercial invoice is in `CNY` or `EUR`, while the shipping line's freight statement on the Bill of Lading is billed in `USD`, but the declarant enters the `USD` freight number under `CNY` or `EUR` in #strong[External Freight Currency Code].
- #strong[Impact:] ASYCUDAWorld multiplies the `USD` freight figure by the `CNY` or `EUR` exchange rate, producing a severely distorted #strong[External Freight Amount in KHR].
- #strong[How to Fix:] Always verify the actual billing currency printed on each supporting document (Commercial Invoice vs. Freight Invoice / Bill of Lading vs. Insurance Policy) and select the matching ISO 4217 code in #strong[External Freight Currency Code], #strong[Insurance Currency Code], and #strong[Other Costs Currency Code].

#divider()

== Error 5: Claiming Unsubstantiated Deductions in Deductions Amount (Foreign Currency)
- #strong[Symptom:] Entering an arbitrary discount or estimated domestic trucking deduction in #strong[Deductions Amount (Foreign Currency)] without separate itemization on the commercial invoice or supporting transport contracts.
- #strong[Impact:] Rejection of the deduction during customs valuation audit and issuance of a post-clearance or pre-clearance reassessment notice.
- #strong[How to Fix:] Only enter deductions that are legally permissible under Prakas No. 387 MEF (such as clearly itemized post-importation inland transport inside Cambodia under `DAP`/`DDP` terms or qualifying trade discounts granted prior to valuation) and attach the supporting breakdown to the SAD.

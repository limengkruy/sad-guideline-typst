Below are the most frequent errors encountered when completing the **SAD - Valuation Note - General Segment** in ASYCUDAWorld, their impact on customs clearance, and how to prevent them.

---

## Error 1: Omitting External Freight or Insurance on `FOB` / `EXW` / `FCA` Declarations

- **Symptom:** **Incoterms Code** is `FOB` (e.g., `FOB SHANGHAI`), yet **External Freight Amount (Foreign Currency)** and **Insurance Premium Amount (Foreign Currency)** are left at `0.00`, causing **Total CIF Customs Value in KHR** to equal only the `FOB` invoice value.
- **Impact:** Under-valuation of the CIF tax base, immediate query by the Customs Verification Officer, reassessment of customs duty, Special Tax, and VAT, and potential administrative penalties under the Law on Customs.
- **How to Fix:** Under `EXW`, `FCA`, `FAS`, or `FOB` terms, always declare the international freight from the Bill of Lading / freight invoice in **External Freight Amount (Foreign Currency)** and the marine/air insurance premium in **Insurance Premium Amount (Foreign Currency)** (or apply the statutory GDCE presumptive insurance calculation when uninsured).

---

## Error 2: Double-Counting Freight and Insurance on a `CIF` Invoice

- **Symptom:** The commercial invoice is already billed on a `CIF SIHANOUKVILLE PORT` basis (with freight and insurance included in the Box 22 invoice total), but the declarant also enters the freight and insurance amounts in **External Freight Amount (Foreign Currency)** and **Insurance Premium Amount (Foreign Currency)** on the Valuation Note.
- **Impact:** The freight and insurance amounts are added a second time into **Total Added Costs in KHR**, inflating **Total CIF Customs Value in KHR** and causing an overpayment of import duties and taxes.
- **How to Fix:** When the commercial invoice total in Box 22 already includes freight and insurance under `CIF` or `CIP` terms, keep **External Freight Amount (Foreign Currency)** and **Insurance Premium Amount (Foreign Currency)** at `0.00` (unless separate unbilled surcharges apply), or declare the net `FOB` invoice value if freight and insurance are billed on separate invoices.

---

## Error 3: Selecting Calculation Working Mode `0` When Expecting Automatic Header Apportionment

- **Symptom:** A multi-item declaration has lump-sum ocean freight and insurance entered on the General Segment, but **Calculation Working Mode** is left at `0`.
- **Impact:** ASYCUDAWorld does not prorate the header-level costs across the individual items, resulting in a mismatch between **Total CIF Customs Value in KHR** on the General Segment and the sum of **Item CIF Customs Value in KHR** on the Item Segments.
- **How to Fix:** Set **Calculation Working Mode** to `1` (apportionment by value) or `2` (apportionment by weight/hybrid) whenever consignment-wide costs are entered on the General Segment for a multi-item declaration.

---

## Error 4: Using the Invoice Currency Code for Freight Billed in a Different Currency

- **Symptom:** The commercial invoice is in `CNY` or `EUR`, while the shipping line's freight statement on the Bill of Lading is billed in `USD`, but the declarant enters the `USD` freight number under `CNY` or `EUR` in **External Freight Currency Code**.
- **Impact:** ASYCUDAWorld multiplies the `USD` freight figure by the `CNY` or `EUR` exchange rate, producing a severely distorted **External Freight Amount in KHR**.
- **How to Fix:** Always verify the actual billing currency printed on each supporting document (Commercial Invoice vs. Freight Invoice / Bill of Lading vs. Insurance Policy) and select the matching ISO 4217 code in **External Freight Currency Code**, **Insurance Currency Code**, and **Other Costs Currency Code**.

---

## Error 5: Claiming Unsubstantiated Deductions in Deductions Amount (Foreign Currency)

- **Symptom:** Entering an arbitrary discount or estimated domestic trucking deduction in **Deductions Amount (Foreign Currency)** without separate itemization on the commercial invoice or supporting transport contracts.
- **Impact:** Rejection of the deduction during customs valuation audit and issuance of a post-clearance or pre-clearance reassessment notice.
- **How to Fix:** Only enter deductions that are legally permissible under Prakas No. 387 MEF (such as clearly itemized post-importation inland transport inside Cambodia under `DAP`/`DDP` terms or qualifying trade discounts granted prior to valuation) and attach the supporting breakdown to the SAD.

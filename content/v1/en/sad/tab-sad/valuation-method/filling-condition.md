## Mandatory vs. Conditional Status

Whether **Box 43 (Valuation Method)** must be populated depends on the declaration model in **Box 1** and the customs procedure in **Box 37**:

| Declaration Regime | Box 43 Status | Required Entry |
| :--- | :--- | :--- |
| **All Import Declarations (`IM 4`, `IM 5`, `IM 6`, `IM 7`)** | **Mandatory / Standard** | Select the applicable WTO Valuation Method code (`"1"` to `"6"`). In standard commercial import transactions supported by a bona fide sale invoice, enter `"1"` (Transaction Value). |
| **Import Adjusted via CVDS / Fallback Method (`Method 6`)** | **Mandatory** | Enter `"6"` (or the specific sequential method `"2"`–`"6"` determined during customs valuation review) when the declared invoice price is rejected or when no sale for export exists. |
| **Import of Free-of-Charge Goods, Samples, Gifts, or Leased Machinery (No Sale)** | **Mandatory** | Cannot use `"1"` (since there is no sale for export); must enter the applicable alternative method (`"2"`, `"3"`, or `"6"` Fallback Method). |
| **Outright Export Declarations (`EX 1`, `EX 3`)** | **Leave Blank / Optional** | Normally left blank (`""`) for exports unless specifically required for export duty valuation under GDCE instructions. |
| **Customs Transit (`TR 8` / `IM 8`)** | **Leave Blank / Optional** | Left blank (`""`) or `"1"` depending on transit guarantee valuation configuration. |

---

## Field-Specific Conditions

### Valuation Method Code

1. **Prerequisites for Declaring Method `1` (Transaction Value)**: The declarant may select `"1"` in `Valuation Method Code` only if:
   - The goods are the subject of an actual **bona fide sale for export to Cambodia**;
   - There are no restrictions on the disposition or use of the goods by the buyer (other than those permitted by Law on Customs Article 21);
   - The sale or price is not subject to some condition or consideration for which a value cannot be determined; and
   - Either the buyer and seller are **not related**, or if they are related, the relationship did not influence the price.
2. **Sequential Order Requirement for Methods `2` to `6`**: If Method `1` is inapplicable or rejected by GDCE following formal valuation consultation, Methods `2`, `3`, `4`, `5`, and `6` must be applied in strict numerical sequence (except that the order of Method `4` and Method `5` may be reversed at the importer's request with customs approval).

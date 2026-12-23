ASYCUDA World and customs officers verify Box 28 (**28 - Financial and Banking Data**) against valuation, invoice, and transaction nature fields across the SAD:

1. **Box 28 vs. Box 24 (`nature-of-transactions` - 24 - Nature of Transaction):**
   - When Box 24 indicates an outright commercial purchase/sale (`10` or `11`), the payment terms declared in **Terms of Payment Code** (`1` = `L/C`, `2` = `T/T`, `3` = Cash, `4` = Documentary Collection) must be consistent with a commercial financial settlement.
   - Conversely, if Box 24 declares a transaction without financial compensation (e.g., `30` = Free-of-charge gifts, humanitarian aid, or samples), declaring a commercial Letter of Credit (`1`) in Box 28 is contradictory and triggers a query.
2. **Box 28 vs. Box 22 (`currency-total-invoice-amount` - 22 - Currency and Total Invoice Amount):**
   - During customs valuation review or Post-Clearance Audit (PCA), the currency and total amount remitted under the **Bank File / L/C Reference** in Box 28 must reconcile with the invoice currency and total invoice amount declared in Box 22 (accounting for any agreed advance deposits or credit terms).
3. **Box 28 vs. Box 44 / Attached Documents Tab (`tab-attached-document`):**
   - When **Terms of Payment Code** is `1` (Letter of Credit `L/C`) and an `L/C` number is entered in **Bank File / L/C Reference**, the Documentary Letter of Credit or bank advice should be consistent with the commercial invoice and supporting financial documents attached to the SAD.
4. **Distinction Between Box 28 and Box 48 (`deferred-payment` - 48 - Deferred Payment):**
   - Box 28 records **commercial banking data for the payment of goods** between the importer and foreign supplier, whereas Box 48 (`deferred-payment`) and Box B (`accounting-details`) record **customs duty and tax payment/credit accounts** with GDCE.

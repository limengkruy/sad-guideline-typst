| Sub-field Title | Condition | Applicable Regimes & Scenarios |
| :--- | :--- | :--- |
| **Gross Mass (kg)** | **Mandatory** | Required for **every item** on all import (`IM`), export (`EX`), and transit (`TR`) declarations in ASYCUDA World. |

### Scenario-Specific Rules

1. **Single-Item Consignment:**
   - Enter the total gross weight in kilograms (`kg`) of the entire shipment as stated on the Bill of Lading (B/L), Air Waybill (AWB), and Packing List in **Gross Mass (kg)**.
2. **Multi-Item Consignment With Itemized Packing List Weights:**
   - Enter the specific gross weight in kilograms (`kg`) of each commodity item line as itemized on the Packing List. The sum of **Gross Mass (kg)** across all item lines (Item 1 + Item 2 + ... + Item $N$) must equal the total gross weight shown on the transport document (B/L or AWB).
3. **Multi-Item Consignment Packaged Together (Shared Outer Packing / Pallets):**
   - When multiple tariff items are packed together in shared crates or pallets and the Packing List only provides individual net weights plus a combined total gross weight, apportion the weight of the shared outer packaging/pallets proportionally across the items (based on their net weight) so that `Gross Mass (kg) >= Net Mass (kg)` for every item and the sum of all items' **Gross Mass (kg)** equals the B/L total gross weight.
4. **Bulk Cargo (Liquid or Dry Bulk):**
   - For unpackaged bulk cargo (e.g., bulk cement, bulk grain, bulk petroleum), **Gross Mass (kg)** in Box 35 is equal to **Net Mass (kg)** in Box 38 (`Gross Mass (kg) = Net Mass (kg)`).

> [!NOTE]
> **Proportional Allocation of Pallet and Outer Crate Weight:**
> When a commercial shipment contains multiple HS commodity items packed together on shared wooden pallets or in mixed master cartons, the Packing List sometimes lists the exact net weight per item but only provides a single total gross weight for the entire consignment. In such cases, the declarant should prorate the total packaging/pallet weight across the item lines in proportion to each item's net weight:
> $$\text{Item Gross Mass}_i = \text{Item Net Mass}_i \times \left(\frac{\text{Total B/L Gross Mass}}{\text{Total Net Mass}}\right)$$
> Ensure that rounding is adjusted on the final item line so that $\sum \text{Item Gross Mass}_i$ matches the Bill of Lading gross weight to the exact decimal.

### Additional Operational Guidance

1. **Small Consignments Weighing Less Than 1 Kilogram:**
   - For air courier or high-value low-weight items (e.g., jewelry, microchips, pharmaceutical samples) weighing less than `1 kg`, express **Gross Mass (kg)** as a decimal fraction in kilograms up to 3 decimal places (e.g., `450 grams` = `0.45` or `0.450` kg). Never round down to `0`.
2. **Consistency with Box 6 (`total-packages`):**
   - During cargo clearance and gate-out release, terminal operators verify both the total package count (Box 6 / Box 31) and the total gross weight ($\sum \text{Box 35}$) against the electronic release order.

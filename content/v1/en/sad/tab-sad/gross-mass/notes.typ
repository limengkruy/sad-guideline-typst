#block[
#block[
Note

]
#strong[Proportional Allocation of Pallet and Outer Crate Weight:]
When a commercial shipment contains multiple HS commodity items packed together on shared wooden pallets or in mixed master cartons, the Packing List sometimes lists the exact net weight per item but only provides a single total gross weight for the entire consignment. In such cases, the declarant should prorate the total packaging/pallet weight across the item lines in proportion to each item's net weight:
$ upright("Item Gross Mass")_i = upright("Item Net Mass")_i times (upright("Total B/L Gross Mass") / upright("Total Net Mass")) $
Ensure that rounding is adjusted on the final item line so that $sum upright("Item Gross Mass")_i$ matches the Bill of Lading gross weight to the exact decimal.

]
=== Additional Operational Guidance
+ #strong[Small Consignments Weighing Less Than 1 Kilogram:]
  - For air courier or high-value low-weight items (e.g., jewelry, microchips, pharmaceutical samples) weighing less than `1 kg`, express #strong[Gross Mass (kg)] as a decimal fraction in kilograms up to 3 decimal places (e.g., `450 grams` = `0.45` or `0.450` kg). Never round down to `0`.
+ #strong[Consistency with Box 6 (`total-packages`):]
  - During cargo clearance and gate-out release, terminal operators verify both the total package count (Box 6 / Box 31) and the total gross weight ($sum upright("Box 35")$) against the electronic release order.

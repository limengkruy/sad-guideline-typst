== 1. Bulk Upload of Container Lists for Large Shipments
- When a single SAD covers a large number of containers (e.g., 10 to 100+ containers of raw materials, cement, steel coils, or agricultural commodities under one Master Bill of Lading), declarants can use the ASYCUDA World #strong[XML / CSV Container Import Utility] to upload all rows into the #strong[Declared Containers Grid] (`container-list`) in one step rather than typing each container manually.
- Regardless of whether containers are entered manually or uploaded in bulk, every row must pass the ISO 6346 11-character format validation and package total reconciliation with #strong[SAD Box 6].

== 2. Multi-Item Allocation Inside a Single Container (`FCL` Consolidation)
- If a single consignee imports multiple tariff items (e.g., Item 1, Item 2, and Item 3) stuffed together inside the same physical container (e.g., `MSKU4589123`), the declarant may either:
  + Enter `0` in #strong[Item Number] on a single container row indicating the container is shared across declared items (with the combined package count of that container), OR
  + Enter separate container allocation lines referencing each #strong[Item Number] (`1`, `2`, `3`) with the respective package count per item.
- In both cases, ASYCUDA World recognizes the unique #strong[Container Identification Number] (`MSKU4589123`) so that the #strong[Container Scanning Fee (`SCF`)] is charged only once per physical container.

== 3. SOLAS Verified Gross Mass (VGM) Compliance
- For sea exports (`EX 1`, `EX 2`, `EX 3`) departing from #strong[Sihanoukville Autonomous Port (`KHKOS`)] or #strong[Phnom Penh Autonomous Port (`KHPAP`)], the #strong[Container Tare Weight (kg)] and #strong[Container Gross Weight (kg)] declared in the #strong[Containers Tab] should align with the #strong[SOLAS Verified Gross Mass (VGM)] certificate submitted to the ocean carrier and port terminal operator.

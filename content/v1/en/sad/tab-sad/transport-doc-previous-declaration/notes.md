> [!IMPORTANT]
> **Automated Cargo Manifest & Suspense Ledger Write-Off (`tab-write-off`):**
> Box 40 (**40 - Transport Document / Previous Declaration**) is the primary key linking the SAD Item Segment to ASYCUDA World's **Write-Off Tab (`tab-write-off`)**. When the SAD is registered and assessed:
> - For **direct imports/exports**, ASYCUDA World automatically deducts the declared packages and gross mass from the electronic Bill of Lading / Air Waybill in the Cargo Manifest module.
> - For **suspense regimes** (Bonded Warehouse `IM 7`, Temporary Admission `IM 5`, Inward Processing), ASYCUDA World automatically deducts the declared quantity, weight, and value from the open balance of the previous SAD item line.

### Additional Operational Guidance

1. **Multi-Item SADs Covered by a Single Bill of Lading:**
   - When a single Bill of Lading covers multiple HS commodity item lines on the same SAD, repeat the exact same **Transport Document / Previous Declaration No.** and **Transport Document Issue Date** in Box 40 on every item line covered by that Bill of Lading. ASYCUDA World aggregates the packages and gross mass across all items sharing that B/L number to write off the manifest waybill.
2. **Consolidated Shipments Involving Multiple Bills of Lading:**
   - Only goods belonging to the same consignee and arriving on the same means of transport may be declared together in accordance with GDCE consolidation rules, with each item line referencing its respective B/L in Box 40.

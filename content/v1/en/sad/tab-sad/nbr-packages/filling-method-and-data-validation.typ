Declarants must enter the aggregate physical package count in #strong[Total Number of Packages] in accordance with the transport and packing documents:

=== Total Number of Packages
- #strong[Entry Method:] Manual numeric entry by the declarant or customs broker.
- #strong[Data Type and Format:] Whole non-negative integer (`number`). Do not enter unit-of-measure codes (such as `"CTN"`, `"PK"`, or `"PLT"`), commas, decimals, or text descriptions; package type codes belong in #strong[31 - Packages and Description of Goods].
- #strong[Counting Rules for Outer Packages vs. Inner Retail Units:] Always enter the number of #strong[outer shipping packages] as stated on the Bill of Lading, Air Waybill, and Cargo Manifest (for example, `450` cartons or `20` shrink-wrapped pallets), not the number of inner retail pieces or supplementary tariff units (which belong in #strong[41 - Supplementary Units]).
- #strong[Shared Packaging Across Multiple Items:] When several tariff items are packed together inside the same outer carton or pallet, enter the physical package count on the primary item line in #strong[31 - Packages and Description of Goods] and enter `0` packages on the secondary item lines sharing those same packages, so that the sum across all items equals #strong[Total Number of Packages].
- #strong[Pre-Submission Verification:] Confirm that #strong[Total Number of Packages] matches the exact package figure on the Cargo Manifest (`tab-write-off`), Bill of Lading / Air Waybill, and Packing List before validating the SAD.

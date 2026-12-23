== Summary of Sub-Field Conditions
Because #strong[Box 44] consolidates multiple regulatory and documentary functions, its sub-fields are #strong[conditionally mandatory] depending on the commodity's HS classification (#strong[Box 33]), preferential tariff claim (#strong[Box 36]), and customs procedure (#strong[Box 37]):

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field Title], [Condition Status], [When Required],),
    table.hline(),
    [#strong[`License / Permit Reference Number`]], [#strong[Conditionally Mandatory]], [Mandatory whenever the item's HS code in #strong[Box 33] is subject to import/export licensing under #strong[Sub-Decree No. 370 ANKr.BK] or when #strong[Box 37] claims a QIP Master List / statutory exemption (`030`, `032`, etc.) requiring automated quota write-off. Leave blank (`""`) if no quota-controlled license applies.],
    [#strong[`Deducted Value from License`]], [#strong[Conditionally Mandatory]], [Mandatory when `License / Permit Reference Number` is populated and the license/Master List is controlled by monetary value (`0` if controlled solely by quantity or when no license applies).],
    [#strong[`Deducted Quantity from License`]], [#strong[Conditionally Mandatory]], [Mandatory when `License / Permit Reference Number` is populated and the license/Master List is controlled by physical quantity (`0` if controlled solely by value or when no license applies).],
    [#strong[`Value Detail Item Code`]], [#strong[Conditional / Optional]], [Populate only when a specific item valuation sub-code is required by GDCE; otherwise leave blank (`""`).],
    [#strong[`Attached Document Code`]], [#strong[Mandatory (System / Declarant)]], [Required on every commercial SAD item line to link mandatory supporting documents (Commercial Invoice, Packing List, B/L, C/O, Permits) declared in the #strong[Attached Document] tab.],
    [#strong[`Previous Document Reference`]], [#strong[Conditional]], [Populate when referencing an administrative release note, prior customs file, or supplementary prior document not already captured in #strong[Box 40]\; otherwise leave blank (`""`).],
    [#strong[`Additional Warehouse Code`]], [#strong[Conditional]], [Populate only for inter-warehouse transfers or secondary bonded storage tracking; otherwise leave blank (`""`).],
    [#strong[`Reserved Regulatory Field`]], [#strong[Conditional / Optional]], [Populate only when instructed by a specific GDCE operational circular; otherwise leave blank (`""`).],
    [#strong[`Item Remarks / Free Text`]], [#strong[Optional / Recommended]], [Recommended whenever additional explanation of duty relief, technical specifications, third-country invoicing, or partial shipment status assists customs verification; otherwise leave blank (`""`).],
  )]
  , kind: table
  )

#divider()

== Detailed Conditions by Sub-Field
=== License / Permit Reference Number
Must be populated whenever the commodity requires an LPCO from a line ministry (e.g., Ministry of Agriculture, Forestry and Fisheries `MAFF`, Ministry of Health `MoH`, Ministry of Environment `MoE`, Ministry of Industry, Science, Technology & Innovation `MISTI`, Ministry of Mines and Energy `MME`, or Council for the Development of Cambodia `CDC`) registered in CNSW / ASYCUDA World.

=== Deducted Value from License
Must match the exact invoice/customs value of the item line being written off against the active license balance in the #strong[Write Off] tab.

=== Deducted Quantity from License
Must match the exact physical quantity (in the license's governing unit, such as `KGM`, `U`, `LTR`, or `MTK`) being written off from the active license balance.

=== Value Detail Item Code
Used only for specialized valuation rule tagging; leave empty (`""`) for standard declarations.

=== Attached Document Code
Must reflect the document type code(s) of the supporting documents attached to the item line (such as `001` Commercial Invoice, `002` Packing List, `861` / `003` Certificate of Origin, `851` Import Permit, `911` QIP Master List).

=== Previous Document Reference
Used to record supplementary prior administrative or customs references when applicable.

=== Additional Warehouse Code
Used only when a secondary licensed customs bonded warehouse is involved in the transaction.

=== Reserved Regulatory Field
Reserved for GDCE special regulatory control tags; leave empty (`""`) unless directed by customs.

=== Item Remarks / Free Text
Used for clear, concise explanatory notes (for example, `"Cleared under CDC QIP Master List Approval No. ..."` or `"Third-Country Invoice issued by SG regional headquarters"`).

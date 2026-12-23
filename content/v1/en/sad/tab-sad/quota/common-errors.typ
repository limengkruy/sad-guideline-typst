== Frequent Data-Entry Errors and How to Resolve Them
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Error Symptom / ASYCUDA Warning], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[`Quota Reference Code does not exist` / `Invalid Quota Code`]], [The declarant typed placeholder text such as `"NONE"`, `"N/A"`, `"0"`, or `"000"` into #strong[Quota Reference Code], or entered a permit number from Box 44 instead of an ASYCUDA quota code.], [Clear Box 39 completely (`""`) if the item is not subject to an ASYCUDA tariff quota. If a permit or QIP Master List applies, declare its reference number in the #strong[Attached Document Tab] (`tab-attached-document`), not in Box 39.],
    [#strong[`Quota balance insufficient` / `Requested quantity exceeds available quota`]], [The quantity declared in Box 38 (`Net Mass (kg)`) or Box 41 (`Supplementary Units`) is larger than the remaining balance on the referenced quota in Box 39.], [Verify the remaining quota balance in ASYCUDA World. If the shipment exceeds the remaining quota ceiling, split the commodity into #strong[two separate SAD item lines]:#linebreak()1. #strong[Item 1:] Quantity equal to the remaining quota balance (with the #strong[Quota Reference Code] in Box 39).#linebreak()2. #strong[Item 2:] The excess quantity (with Box 39 left blank `""`, assessed at the standard out-of-quota tariff rate).],
    [#strong[`Quota expired or not active on registration date`]], [The quota referenced in Box 39 belongs to a previous calendar/fiscal year (e.g., `2024` instead of `2025`) or has passed its validity window.], [Check the validity dates of the quota allocation and update Box 39 with the current year's active #strong[Quota Reference Code], or clear the goods under standard MFN/non-quota tariff treatment if the quota was not renewed.],
    [#strong[`Commodity code not eligible for declared quota`]], [The 8-digit HS code in Box 33 does not match the list of tariff lines authorized under the quota code entered in Box 39.], [Verify the 8-digit AHTN classification in Box 33 (`HS Commodity Code (8-digit)`) against the official tariff quota schedule. Ensure that the quota code is entered on the correct item line in multi-item declarations.],
    [#strong[`TIN not authorized for enterprise quota`]], [An enterprise-specific quota code was entered in Box 39, but the Importer TIN in Box 8 does not match the beneficiary TIN registered for that quota.], [Confirm that the Importer TIN in Box 8 is the exact legal entity to which the quota was allocated. Quota allocations are non-transferable between different TINs.],
  )]
  , kind: table
  )

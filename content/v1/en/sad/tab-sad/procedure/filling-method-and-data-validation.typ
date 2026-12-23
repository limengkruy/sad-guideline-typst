== Step-by-Step Filling Guide
=== Extended Procedure Code (4-digit)
+ #strong[Identify the Requested Regime (First 2 Digits)]: Determine the customs procedure requested for the current declaration:
  - `40` --- Release for free circulation / home consumption;
  - `51` --- Temporary admission for inward processing (manufacturing/processing for export);
  - `53` --- Temporary admission for return in the same state (exhibitions, contractor machinery, testing equipment);
  - `71` --- Placement into a licensed Customs Bonded Warehouse;
  - `10` --- Outright permanent export;
  - `30` / `31` --- Re-export discharging a prior temporary/suspense procedure;
  - `80` --- Customs transit.
+ #strong[Identify the Previous Regime (Last 2 Digits)]:
  - Enter `00` if the goods are arriving directly from abroad (or being exported directly from domestic free circulation) with no prior open customs regime.
  - Enter the 2-digit code of the preceding regime (`71`, `51`, `53`, etc.) if the goods are being discharged from an existing customs warehouse or temporary admission declaration.
+ #strong[Select from Dropdown]: Select the resulting 4-digit code (e.g., `4000`, `4071`, `5100`, `1000`, `3051`) from the ASYCUDA World reference list.

=== National Procedure Code (3-digit)
+ #strong[Select National Code Compatible with the 4-Digit CPC]: After selecting the 4-digit extended procedure code, open the dropdown list for `National Procedure Code (3-digit)`. ASYCUDA World filters the available 3-digit national codes to those legally paired with the chosen 4-digit CPC.
+ #strong[Enter `000` for Standard Duty/Tax Treatment]: Select `000` when no special national exemption or incentive is claimed.
+ #strong[Select Specific Exemption Code for Approved Relief]: Select the exact 3-digit national code (e.g., `030`, `032` for QIP Master List imports, `001` for diplomatic missions) corresponding to the official GDCE/MEF authorization letter or CNSW Master List reference.

#divider()

== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field], [Validation Rule], [Error / Rejection Behavior],),
    table.hline(),
    [#strong[`Extended Procedure Code (4-digit)`]], [Must be a valid 4-digit numeric code in the GDCE CPC table whose first digit matches the #strong[Box 1] Declaration Model (`IM 4` -\> `4xxx`, `IM 5` -\> `5xxx`, `IM 7` -\> `7xxx`, `EX 1` -\> `1xxx`, `EX 3` -\> `3xxx`, `TR 8` -\> `8xxx`).], [Hard error: `"Procedure code incompatible with Model of Declaration"` if Box 1 and Box 37 conflict.],
    [#strong[`National Procedure Code (3-digit)`]], [Must be a 3-digit code linked to the selected 4-digit CPC in the ASYCUDA World tariff/procedure configuration table.], [Hard error: `"Invalid National Procedure Code combination"` if an unauthorized 4-digit + 3-digit pair is entered.],
    [#strong[Item Consistency Restriction]], [Under GDCE SAD rules, mixing incompatible customs regimes (e.g., `4000` home consumption and `7100` warehousing) within the same SAD is prohibited.], [System blocks registration if items on the same SAD belong to incompatible general models.],
  )]
  , kind: table
  )

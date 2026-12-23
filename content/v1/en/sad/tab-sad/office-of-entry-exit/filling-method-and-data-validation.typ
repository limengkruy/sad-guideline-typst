Declarants complete #strong[29 - Office of Entry/Exit] by selecting the verified GDCE border customs office code from the ASYCUDA World reference list:

=== Office of Entry/Exit Code
- #strong[Entry Method:] Select from the ASYCUDA World customs office dropdown list or enter the official alphanumeric office code manually.
- #strong[Data Type and Format:] Uppercase alphanumeric string (`text`, starting with the prefix `KH` followed by the location/branch identifier, such as `"KHKOS"`, `"KHBAV"`, `"KHPOI"`, `"KHPNH"`, `"KHTIA"`).
- #strong[Selection Rules:]
  - #strong[For Imports (`IM`):] Select the border customs office where the active means of transport (#strong[21 - Identity and Nationality of Active Means of Transport Crossing the Border]) first crosses the Cambodian border and where the inward Cargo Manifest is registered.
  - #strong[For Exports (`EX`):] Select the border customs office, seaport, or international airport through which the exported cargo will physically exit Cambodia.
  - #strong[For Customs Transit (`IM 8` / `TT`/`TR`):] Select the border office of entry (or exit for outward transit) in accordance with the transit route declared in Boxes 51 and 53.

=== Office of Entry/Exit Name
- #strong[Entry Method:] Auto-populated and read-only in the ASYCUDA World interface once #strong[Office of Entry/Exit Code] is selected.
- #strong[Data Type and Format:] Text string (`text`) displaying the official GDCE office name.
- #strong[Pre-Submission Verification:] Verify that #strong[Office of Entry/Exit Code] matches the port of discharge / place of delivery on the Bill of Lading, Air Waybill, or Road Transit Manifest and is compatible with #strong[25 - Mode of Transport at Border].

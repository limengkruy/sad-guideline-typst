#strong[Containerized Transport Flag (Ctr.)] in Box `19 - Container (Ctr.)` is cross-validated against four key areas of the declaration package:

+ #strong[Linkage with the `Containers` Tab (`SAD - Containers`):]
  - If #strong[Containerized Transport Flag (Ctr.)] is `true`, the #strong[Containers] tab must contain at least one container record, and every container listed must have valid ISO type/size, `FCL`/`LCL` status, package count, and gross weight.
  - If #strong[Containerized Transport Flag (Ctr.)] is `false`, the #strong[Containers] tab must be empty; any residual container lines left in the #strong[Containers] tab will trigger a validation error.
+ #strong[Consistency with `Box 31 - Packages and Description of Goods`:]
  - When #strong[Containerized Transport Flag (Ctr.)] is `true`, the container number sub-fields in `Box 31` must be completed for each containerized item and must match the container numbers listed on the #strong[Containers] tab.
+ #strong[Alignment with `Box A - Manifest Reference` (Electronic Cargo Manifest):]
  - When an electronic manifest is linked in `Box A`, the containerization status in Box `19 - Container (Ctr.)` must match the waybill type on the carrier's manifest. A containerized waybill (`FCL` or `LCL`) on the manifest cannot be written off properly if #strong[Containerized Transport Flag (Ctr.)] is left unchecked (`false`).
+ #strong[Coherence with `Box 25 - Mode of Transport at Border`:]
  - While maritime (`1`) and rail/road (`2`/`3`) consignments may be either containerized (`true`) or non-containerized (`false`), airfreight consignments (`Box 25 = 4`) and postal/fixed-transport consignments are almost always non-containerized (`false`) because aircraft Unit Load Devices (ULDs) are not treated as ISO freight containers in Box `19`.

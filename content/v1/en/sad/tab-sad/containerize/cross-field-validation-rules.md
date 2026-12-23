**Containerized Transport Flag (Ctr.)** in Box `19 - Container (Ctr.)` is cross-validated against four key areas of the declaration package:

1. **Linkage with the `Containers` Tab (`SAD - Containers`):**
   - If **Containerized Transport Flag (Ctr.)** is `true`, the **Containers** tab must contain at least one container record, and every container listed must have valid ISO type/size, `FCL`/`LCL` status, package count, and gross weight.
   - If **Containerized Transport Flag (Ctr.)** is `false`, the **Containers** tab must be empty; any residual container lines left in the **Containers** tab will trigger a validation error.
2. **Consistency with `Box 31 - Packages and Description of Goods`:**
   - When **Containerized Transport Flag (Ctr.)** is `true`, the container number sub-fields in `Box 31` must be completed for each containerized item and must match the container numbers listed on the **Containers** tab.
3. **Alignment with `Box A - Manifest Reference` (Electronic Cargo Manifest):**
   - When an electronic manifest is linked in `Box A`, the containerization status in Box `19 - Container (Ctr.)` must match the waybill type on the carrier's manifest. A containerized waybill (`FCL` or `LCL`) on the manifest cannot be written off properly if **Containerized Transport Flag (Ctr.)** is left unchecked (`false`).
4. **Coherence with `Box 25 - Mode of Transport at Border`:**
   - While maritime (`1`) and rail/road (`2`/`3`) consignments may be either containerized (`true`) or non-containerized (`false`), airfreight consignments (`Box 25 = 4`) and postal/fixed-transport consignments are almost always non-containerized (`false`) because aircraft Unit Load Devices (ULDs) are not treated as ISO freight containers in Box `19`.

In the ASYCUDA World user interface, **Containerized Transport Flag (Ctr.)** is operated as a checkbox (`true` / `false`), which maps directly to the single-digit standard SAD indicator codes specified in Appendix A of Prakas No. 1447 MEF:

| Checkbox State (JSON / UI) | Printed SAD Code | Meaning and Operational Usage |
|---|---|---|
| `true` (Checked) | `1` | **Containerized Cargo:** Goods are transported in ISO freight shipping containers (`FCL` or `LCL`). Activates the **Containers** tab and container fields in `Box 31`. |
| `false` (Unchecked) | `0` | **Non-Containerized Cargo:** Goods are transported loose, in bulk, break-bulk, on pallets, in standard airfreight ULDs, or on non-containerized road trucks. |

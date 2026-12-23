### Containerized Transport Flag (Ctr.)

**Containerized Transport Flag (Ctr.)** is a boolean checkbox field (`checkbox`) on the ASYCUDA World SAD interface:

1. **Entry Method:**
   - **Check the box (`true`)** if the Bill of Lading, Sea Waybill, multimodal transport document, or Cargo Manifest (`Box A`) shows that the goods are loaded inside one or more shipping containers (whether `FCL` full container or `LCL` consolidated container).
   - **Leave the box unchecked (`false`)** if the goods are transported without ISO shipping containers (such as standard airfreight under an Air Waybill, bulk cargo, break-bulk pallets, or conventional non-containerized trucks).
2. **Data Type & System Representation:**
   - **UI / JSON Data Type:** Boolean (`true` or `false`).
   - **Printed SAD Representation:** When printed on the official SAD form under Prakas No. 1447 MEF, `true` prints as `1` (Containerized) and `false` prints as `0` (Non-containerized).
3. **Technical Validation & Conditional Triggers:**
   - When `true`, ASYCUDA World enables the **Containers** tab and validates that at least one valid container record (with an 11-character ISO 6346 container number, container type/size code, load indicator, seal number, and weight) is entered and linked to the commodity items in `Box 31`.
   - When `false`, the **Containers** tab must remain empty and container sub-fields in `Box 31` are disabled.
4. **Pre-Submission Check:** Always inspect the Bill of Lading or Cargo Manifest before setting **Containerized Transport Flag (Ctr.)**. Remember that `LCL` (Less than Container Load) sea shipments arriving in a consolidator's container before deconsolidation at a CFS warehouse are still containerized at border entry unless the manifest specifically registers them as deconsolidated loose cargo.

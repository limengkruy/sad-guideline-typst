Completing **A - OFFICE OF LODGEMENT/DESTINATION** requires selecting the appropriate customs office, linking the declaration to the registered cargo manifest where applicable, and managing pre-arrival indicators accurately. System-generated registration fields should be verified after validation rather than typed manually during initial drafting.

### Office Code and Office Name

Select the **Office Code** from the ASYCUDA World dropdown list corresponding to the customs office where the declaration is lodged or where transit goods are destined. The code follows the standard five-character alphanumeric GDCE customs office format starting with `KH` (such as `KHPNH`, `KHKOS`, `KHBAV`, or `KHPOI`). Once selected, the system validates the code against the active GDCE customs office reference table and automatically populates the **Office Name** field.

### Pre-lodged Flag, Pre-lodged Serial, Pre-lodged Number, and Pre-lodged Date

When lodging an advance declaration before the vessel, aircraft, or vehicle arrives in Cambodia under Prakas No. 788 MEF.BrK and GDCE Instruction No. 3133/25, check the **Pre-lodged Flag** box (boolean `true`). Upon validation of the pre-lodged SAD, ASYCUDA World assigns or validates the **Pre-lodged Serial** (single uppercase letter), **Pre-lodged Number** (positive integer), and **Pre-lodged Date** in `DD/MM/YYYY` format. For standard declarations lodged after cargo arrival, leave **Pre-lodged Flag** unchecked (`false`) and leave the three pre-lodged reference fields blank.

### Arrival/Departure Flag and Arrival/Departure Date

When the physical consignment arrives at the customs office of entry or clearance, check the **Arrival/Departure Flag** box to confirm arrival (particularly when converting a pre-lodged declaration into an official `C`-series declaration). Enter or select the actual **Arrival/Departure Date** using the `DD/MM/YYYY` calendar format. The system validates that the date is a valid calendar date and, for pre-lodged declarations, is not earlier than the **Pre-lodged Date**.

### Register Serial, Register Number, and Register Date

Do not attempt to manually type values into **Register Serial**, **Register Number**, or **Register Date** when creating a new SAD. When the declarant submits and registers the completed declaration, ASYCUDA World automatically populates **Register Serial** (e.g., `C`), assigns the next sequential **Register Number** for that customs office and year, and stamps the current server date as the **Register Date** (`DD/MM/YYYY`).

### Manifest Reference

Enter or select from the autocomplete list the electronic cargo manifest reference registered by the carrier or shipping agent in ASYCUDA World. The standard format consists of the four-digit registration year, the customs office code, and the sequential manifest registration number (for example, `2025 KHKOS 1042` or `2025-KHKOS-1042`, depending on interface formatting). The system validates that the referenced manifest exists in the selected customs office database and has an active status available for bill-of-lading write-off.

Before submitting the declaration for registration, always verify that the selected **Office Code** matches the customs office where the cargo is physically located or manifested, and confirm that the **Manifest Reference** corresponds to the exact voyage, flight, or road manifest submitted by the carrier.

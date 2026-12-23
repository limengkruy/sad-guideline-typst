Completing #strong[A - OFFICE OF LODGEMENT/DESTINATION] requires selecting the appropriate customs office, linking the declaration to the registered cargo manifest where applicable, and managing pre-arrival indicators accurately. System-generated registration fields should be verified after validation rather than typed manually during initial drafting.

=== Office Code and Office Name
Select the #strong[Office Code] from the ASYCUDA World dropdown list corresponding to the customs office where the declaration is lodged or where transit goods are destined. The code follows the standard five-character alphanumeric GDCE customs office format starting with `KH` (such as `KHPNH`, `KHKOS`, `KHBAV`, or `KHPOI`). Once selected, the system validates the code against the active GDCE customs office reference table and automatically populates the #strong[Office Name] field.

=== Pre-lodged Flag, Pre-lodged Serial, Pre-lodged Number, and Pre-lodged Date
When lodging an advance declaration before the vessel, aircraft, or vehicle arrives in Cambodia under Prakas No. 788 MEF.BrK and GDCE Instruction No. 3133/25, check the #strong[Pre-lodged Flag] box (boolean `true`). Upon validation of the pre-lodged SAD, ASYCUDA World assigns or validates the #strong[Pre-lodged Serial] (single uppercase letter), #strong[Pre-lodged Number] (positive integer), and #strong[Pre-lodged Date] in `DD/MM/YYYY` format. For standard declarations lodged after cargo arrival, leave #strong[Pre-lodged Flag] unchecked (`false`) and leave the three pre-lodged reference fields blank.

=== Arrival/Departure Flag and Arrival/Departure Date
When the physical consignment arrives at the customs office of entry or clearance, check the #strong[Arrival/Departure Flag] box to confirm arrival (particularly when converting a pre-lodged declaration into an official `C`-series declaration). Enter or select the actual #strong[Arrival/Departure Date] using the `DD/MM/YYYY` calendar format. The system validates that the date is a valid calendar date and, for pre-lodged declarations, is not earlier than the #strong[Pre-lodged Date].

=== Register Serial, Register Number, and Register Date
Do not attempt to manually type values into #strong[Register Serial], #strong[Register Number], or #strong[Register Date] when creating a new SAD. When the declarant submits and registers the completed declaration, ASYCUDA World automatically populates #strong[Register Serial] (e.g., `C`), assigns the next sequential #strong[Register Number] for that customs office and year, and stamps the current server date as the #strong[Register Date] (`DD/MM/YYYY`).

=== Manifest Reference
Enter or select from the autocomplete list the electronic cargo manifest reference registered by the carrier or shipping agent in ASYCUDA World. The standard format consists of the four-digit registration year, the customs office code, and the sequential manifest registration number (for example, `2025 KHKOS 1042` or `2025-KHKOS-1042`, depending on interface formatting). The system validates that the referenced manifest exists in the selected customs office database and has an active status available for bill-of-lading write-off.

Before submitting the declaration for registration, always verify that the selected #strong[Office Code] matches the customs office where the cargo is physically located or manifested, and confirm that the #strong[Manifest Reference] corresponds to the exact voyage, flight, or road manifest submitted by the carrier.

### Location of Goods Code

**Location of Goods Code** is an alphanumeric reference-code field (`text`) selected from the ASYCUDA World facility dropdown/autocomplete list:

1. **Entry Method:**
   - First ensure that `Box A - Office Code` is selected, because ASYCUDA World filters the available location codes in Box `30` by the customs office of lodgement.
   - Select the specific port terminal, dry port, airport cargo shed, border examination yard, or SEZ facility code where the goods are physically stored (or scheduled to be discharged) from the dropdown list.
2. **Data Type & Format Validation:**
   - **Data Type:** String (`text`) matching an active facility code in the GDCE ASYCUDA World reference table (typically structured with the office or location prefix followed by a facility/shed identifier).
   - **Reference-List Validation:** Free-text street addresses or unregistered warehouse names are rejected; the value must exist in the official ASYCUDA World location table for the office in `Box A`.
3. **Pre-Submission Verification:**
   - Cross-check **Location of Goods Code** against the discharge terminal or shed shown on the carrier's Electronic Cargo Manifest (`Box A - Manifest Reference`), Arrival Notice, or Delivery Order before registering the declaration.

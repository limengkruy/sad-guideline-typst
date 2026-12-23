Below are the most frequent technical and operational errors encountered when completing the #strong[SAD - Containers (`ព័ត៌មានកុងតឺន័រ`)] section in ASYCUDA World, together with their root causes and corrective actions:

== Container Identification Number
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error / Symptom], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[System displays "Invalid ISO Container Check Digit" or rejects e-Manifest write-off]], [The declarant typed a hyphen, space, or slash inside the container number (e.g., `MSKU-458912-3`), or transposed a digit in the 11-character ISO 6346 string.], [Enter exactly 11 continuous alphanumeric characters (`4 uppercase letters + 7 digits`, e.g., `MSKU4589123`) matching the shipping line's Bill of Lading (`B/L`) and electronic manifest.],
  )]
  , kind: table
  )

== Number of Packages in Container
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error / Symptom], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[SAD validation error: "Sum of packages in containers does not match Box 6"]], [When a shipment spans multiple containers, the declarant entered the total B/L package count in every container row instead of the specific number of packages loaded inside each container.], [Allocate the exact package count per container according to the Container Packing List so that the sum across all rows in the #strong[Declared Containers Grid] equals #strong[SAD Box 6 (`Total Packages`)].],
  )]
  , kind: table
  )

== Container Size & Type Code
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error / Symptom], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[Incorrect Container Scanning Fee (`SCF`) billed on the Assessment Notice (`80,000 KHR` vs. `128,000 KHR`)]], [Selecting `20GP` for a 40-foot container (`40GP` / `40HC`) or vice versa.], [Verify the container size on the Bill of Lading and select the accurate #strong[Container Size & Type Code] (`20GP`, `40GP`, `40HC`, `40RF`) before registering the SAD.],
  )]
  , kind: table
  )

== Container Gross Weight (kg)
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error / Symptom], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[Validation error: `Container Gross Weight (kg)` is less than or equal to `Container Tare Weight (kg)`]], [The declarant swapped the empty tare weight (`empty-weight`) and total gross weight (`gross-weight`), or entered net weight in tons instead of kilograms.], [Enter weights in #strong[kilograms (`kg`)] and ensure #strong[Container Gross Weight (kg)] (`Tare + Cargo Gross Mass`) is strictly greater than #strong[Container Tare Weight (kg)].],
  )]
  , kind: table
  )

== Declared Containers Grid
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Common Error / Symptom], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[SAD Box 19 is set to `1`, but the system reports "No container declared"]], [The declarant filled in the single-container input fields (`Container Identification Number`, `Number of Packages in Container`, etc.) on the screen but forgot to click the #strong["Add"] button to insert the row into the #strong[Declared Containers Grid].], [Always click #strong["Add"] after entering each container's details and verify that all containers appear as rows in the #strong[Declared Containers Grid] before validating the SAD.],
  )]
  , kind: table
  )

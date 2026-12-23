Below are the most frequent errors encountered when completing the #strong[SAD - Vehicles] tab in ASYCUDAWorld, their impact on customs clearance and MPWT vehicle registration, and how to prevent them.

#divider()

== Error 1: Typographical Errors in the 17-Character VIN (`O` vs. `0`, `I` vs. `1`) or Engine Serial Number
- #strong[Symptom:] Entering the letter `O` instead of the number `0` (or `I` instead of `1`) in #strong[Chassis Number / VIN (17-character)] or mis-typing a character of the #strong[Engine Serial Number].
- #strong[Impact:] Even a single-character error causes the #strong[Customs Vehicle Import Certificate / Vignette] to mismatch the physical vehicle stamping. The #strong[Ministry of Public Works and Transport (MPWT)] will reject the vehicle's license plate registration until a formal Post-Entry Amendment (`Post Entry Amendment Number > 0`) and physical re-verification are completed at customs.
- #strong[How to Fix:] Remember that standard ISO 3779 17-character VINs #strong[never] contain the letters `I`, `O`, or `Q`. Always double-check every character of #strong[Chassis Number / VIN (17-character)] and #strong[Engine Serial Number] against the manufacturer invoice, export certificate, Bill of Lading, and physical chassis rubbing/photo before registering the SAD.

#divider()

== Error 2: Declaring Nominal / Rounded Engine Size Instead of Exact Cylinder Displacement (`CC`)
- #strong[Symptom:] Entering `2000` CC for a `1,998 cc` engine or `3000` CC for a `2,995 cc` engine based on the vehicle's marketing badge (`2.0L` or `3.0L`) rather than the exact engineering displacement in $upright("cm")^3$.
- #strong[Impact:] In the AHTN tariff schedule (`Box 33`), duty and Special Tax (`ST`) thresholds fall strictly at `1,500 cc`, `2,000 cc`, `2,500 cc`, and `3,000 cc`. Declaring `3,000 cc` works differently from `3,001 cc`, and mismatching the manufacturer certificate triggers a customs classification/valuation query.
- #strong[How to Fix:] Always enter the exact cubic centimetre (`CC`) figure printed on the manufacturer's Certificate of Conformity / Export Certificate (e.g., `1998`, `2487`, `2755`, `3445`).

#divider()

== Error 3: Entering Only One Row in Declared Vehicles Master Grid for a Multi-Vehicle Item Line
- #strong[Symptom:] A commercial importer declares `3 NMB` of identical trucks on Item `1` (`Box 41 = 3`), but enters only 1 row in #strong[Declared Vehicles Master Grid] (or lists all 3 VINs separated by commas inside a single `vin-chassis` field).
- #strong[Impact:] ASYCUDAWorld rejects registration because the vehicle row count does not match `Box 41`, or fails to generate individual Customs Vehicle Vignettes for the second and third trucks.
- #strong[How to Fix:] Create a separate row in #strong[Declared Vehicles Master Grid] for every single physical vehicle (`1 row = 1 VIN = 1 Customs Vignette`).

#divider()

== Error 4: Mismatch Between Manufacturing / Model Year and the 10th Character of the VIN
- #strong[Symptom:] Declaring #strong[Manufacturing / Model Year] as `2021` to claim a lower used-vehicle valuation base when the 10th character of the 17-character VIN is `P` (`2023`) or `R` (`2024`).
- #strong[Impact:] Detected immediately during `RED`/`YELLOW` lane VIN decoding and physical inspection, resulting in valuation reassessment and administrative penalties.
- #strong[How to Fix:] Verify the vehicle's actual manufacturing/model year using both the manufacturer VIN decoder (`Position 10`) and the physical build plate on the vehicle door jamb.

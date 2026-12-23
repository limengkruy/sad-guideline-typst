Declarants must enter the conveyance details in #strong[18 - Identity and Nationality of Means of Transport at Arrival/Departure] according to the mode of transport used at arrival or departure:

=== Identity of Transport at Arrival/Departure
- #strong[Entry Method:] Manual alphanumeric entry by the declarant or customs broker, taken directly from the Bill of Lading, Air Waybill, Road Cargo Manifest, or Transit Document.
- #strong[Data Type and Format:] Uppercase alphanumeric string (`text`). Format according to the mode of transport:
  - #strong[Maritime / River Transport (`Mode 1` or `8`):] Enter the #strong[Vessel Name and Voyage Number] separated by a space or slash (for example, `"SITC HAIPHONG V.2604S"` or `"MAERSK KAMPOT / 412N"`).
  - #strong[Air Transport (`Mode 4`):] Enter the #strong[IATA Airline Code, Flight Number, and Date] if applicable (for example, `"KE689"` or `"SQ154 / 2026-03-15"`).
  - #strong[Road Transport (`Mode 3`):] Enter the #strong[Tractor Registration Plate and Trailer Registration Plate] separated by a slash (for example, `"3A-4582 / 4R-1120"` or `"PP-3B-8891"`).

=== Nationality of Transport at Arrival/Departure
- #strong[Entry Method:] Select from the ASYCUDA World country dropdown list or enter the 2-letter ISO code manually.
- #strong[Data Type and Format:] 2-character uppercase alphabetic string (`text`, `^[A-Z]{2}$`) conforming to ISO 3166-1 alpha-2.
- #strong[Determination Rule:]
  - For #strong[vessels], select the 2-letter ISO code of the vessel's #strong[flag of registry] (such as `"PA"` for Panama, `"LR"` for Liberia, `"SG"` for Singapore, `"HK"` for Hong Kong, `"KH"` for Cambodia) as shown on the Cargo Manifest.
  - For #strong[road vehicles], select the 2-letter ISO code of the country where the #strong[prime mover (tractor)] is registered (such as `"KH"`, `"VN"`, `"TH"`).
  - For #strong[aircraft], select the 2-letter ISO code of the country where the operating airline is registered (such as `"KH"`, `"KR"`, `"SG"`, `"CN"`).
- #strong[Pre-Submission Verification:] Cross-check #strong[Identity of Transport at Arrival/Departure] and #strong[Nationality of Transport at Arrival/Departure] against the registered electronic Cargo Manifest in ASYCUDA World before validating the SAD.

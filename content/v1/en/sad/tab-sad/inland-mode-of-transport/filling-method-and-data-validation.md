When domestic inland transport under customs control is involved between the border and an inland customs office, declarants complete **Inland Mode of Transport Code** as follows:

### Inland Mode of Transport Code

- **Entry Method:** Select from the ASYCUDA World transport mode dropdown list or enter the single-digit code manually when applicable; otherwise leave blank (`null`).
- **Data Type and Format:** Single-digit positive integer (`number`, `1` to `9`) from the UN/CEFACT Recommendation No. 19 transport mode code list, or `null` when omitted.
- **Selection Rules:**
  - Select `3` (**Road transport**) when the goods move domestically by truck or tractor-trailer between the seaport/airport/border checkpoint and an inland dry port, Special Economic Zone (`SEZ`), or bonded warehouse.
  - Select `2` (**Rail transport**) when the goods move domestically by freight train (for example, along the Sihanoukville–Phnom Penh or Poipet–Phnom Penh railway lines).
  - Select `8` (**Inland waterway transport**) when the goods move domestically by river barge along the Mekong or Tonle Sap rivers.
  - Leave blank (`null`) when customs clearance is completed directly at the border checkpoint, seaport, or airport of arrival/departure (`Box A` = `Box 29`).
- **Pre-Submission Verification:** Check whether **A - Office of Lodgement / Destination** differs from **29 - Office of Entry/Exit**. If they differ, verify that **Inland Mode of Transport Code** matches the inland conveyance declared in **18 - Identity and Nationality of Means of Transport at Arrival/Departure**.

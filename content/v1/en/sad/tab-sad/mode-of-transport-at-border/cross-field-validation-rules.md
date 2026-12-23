ASYCUDA World validates **Border Mode of Transport Code** against the border office, active border transport identity, container indicator, and delivery terms:

1. **Compatibility with Box 29 (`29 - Office of Entry/Exit`):** **Border Mode of Transport Code** must be compatible with the border customs office declared in Box 29:
   - Seaports (such as `KHKOS` Sihanoukville) require maritime transport (`1`) or own propulsion (`9`).
   - International airports (such as `KHPNHAP` / `KHTIA` or Siem Reap) require air transport (`4`), postal (`5`), or own propulsion (`9`).
   - Land border checkpoints (such as `KHBAV` Bavet or `KHPOI` Poipet) require road transport (`3`), rail (`2`), fixed installation (`7`), or own propulsion (`9`).
   - River border checkpoints and river ports (such as Kaam Samnar / `KHPNH` Phnom Penh Autonomous Port) require inland waterway (`8`) or maritime/river (`1`/`8`) per the manifest registration.
2. **Alignment with Box 21 (`21 - Identity and Nationality of Active Means of Transport Crossing the Border`):** The conveyance identifier in Box 21 must match the transport mode in **Border Mode of Transport Code** (vessel name/voyage for `1` or `8`, flight number for `4`, truck/trailer registration plates for `3`). When **Border Mode of Transport Code** is `5` (Postal) or `7` (Fixed installation), Box 21 is exempted.
3. **Distinction from Box 26 (`26 - Inland Mode of Transport`) and Box 18 (`18 - Identity and Nationality of Means of Transport at Arrival/Departure`):** **Border Mode of Transport Code** always records how the goods crossed the external border of Cambodia, whereas **26 - Inland Mode of Transport** records how the goods moved domestically inside Cambodia between the border and an inland customs office.
4. **Consistency with Box 20 (`20 - Delivery Terms`):** Maritime-only Incoterms (`FOB`, `CFR`, `CIF`, `FAS`) in Box 20 ordinarily correspond to waterborne transport (`1` or `8`) in **Border Mode of Transport Code**.

ASYCUDA World validates Box 34 (#strong[34 - Country of Origin Code]) against header origin, tariff preference, commodity classification, and attached origin certificates:

+ #strong[Box 34 vs. Box 16 (`country-of-origin` --- 16 - Country of Origin):]
  - If all item lines on the SAD share the same #strong[Country of Origin Code (34a)] (e.g., all items are `CN`), Box 16 in the General Segment displays that country's name (`China`).
  - If two or more item lines have different #strong[Country of Origin Code (34a)] values (e.g., Item 1 is `CN` and Item 2 is `JP`), Box 16 in the General Segment must reflect `"M"` (`Multiple` / `ច្រើនប្រទេស`).
+ #strong[Box 34 vs. Box 36 (`preference` --- 36 - Tariff Preference):]
  - When a preferential tariff code is claimed in Box 36, #strong[Country of Origin Code (34a)] must be a party to that Free Trade Agreement:
    - `ATIGA`: Box 34a must be an ASEAN Member State (`BN`, `ID`, `LA`, `MM`, `MY`, `PH`, `SG`, `TH`, `VN`).
    - `ACFTA`: Box 34a must be `CN` or an ASEAN Member State under ACFTA rules.
    - `CCFTA`: Box 34a must be `CN`.
    - `CKFTA`: Box 34a must be `KR`.
    - `AJCEP`: Box 34a must be `JP` or an ASEAN Member State.
    - `RCEP`: Box 34a must be a ratifying RCEP Party (`AU`, `BN`, `CN`, `ID`, `JP`, `KR`, `LA`, `MM`, `MY`, `NZ`, `PH`, `SG`, `TH`, `VN`).
+ #strong[Box 34 vs. Box 44 / Attached Documents (`tab-attached-document`) & ASW Scanned Document (`tab-asw-scanned-document`):]
  - When preferential treatment is claimed in Box 36 based on Box 34a, a valid #strong[Certificate of Origin (C/O)] (such as e-Form D via the ASEAN Single Window, Form E, Form RCEP, Form CCFTA, Form AK) issued by the competent authority of the country declared in Box 34a must be referenced and attached.
+ #strong[Box 34 vs. Box 15 (`country-of-export` --- 15 - Country of Dispatch/Export):]
  - #strong[Country of Origin Code (34a)] may differ from Box 15 (`Country of Dispatch/Export Code`) when goods manufactured in one country (e.g., `JP` Japan) are shipped from a regional distribution hub in a third country (e.g., `SG` Singapore). However, if preferential tariff treatment is claimed in Box 36, the direct consignment / transit through third-country rules of the relevant FTA must be satisfied (supported by a Through Bill of Lading or Non-Manipulation Certificate).

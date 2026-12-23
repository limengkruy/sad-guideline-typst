**Inland Mode of Transport Code** in Box **26 - Inland Mode of Transport** is a conditional field that depends on whether customs formalities are completed at an inland customs office separate from the border office of entry or exit:

| Field Title | Requirement Status | Population Method | Applicable Procedures & Conditions |
|---|---|---|---|
| **Inland Mode of Transport Code** | Conditional (C) | Dropdown selection / Manual entry | Required when the customs office of arrival/departure/clearance (**A - Office of Lodgement / Destination**) is an inland customs office, dry port, bonded warehouse, or Special Economic Zone (`SEZ`) distinct from the border office in **29 - Office of Entry/Exit**. Optional / left blank (`null`) when clearance occurs directly at the border office of entry or exit. |

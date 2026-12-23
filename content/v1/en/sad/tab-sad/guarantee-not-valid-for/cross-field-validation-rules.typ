ASYCUDA World validates Box 52 (#strong[52 - Guarantee]) against the transit regime, transit principal, tax calculation, accounting, and destination control fields:

+ #strong[Box 52 vs. Box 1 (`declaration`) & Box 37 (`procedure`):]
  - Box 52 is required when Box 1 is a transit declaration (`IM 8` / `TR 8`) and Box 37 declares a transit procedure (`8000`). On non-transit declarations (`IM 4`, `EX 1`), Box 52 is left blank `""`.
+ #strong[Box 52 vs. Box 50 (`principal` --- 50 - Principal):]
  - When a registered transit guarantee account is entered in #strong[Transit Guarantee Type Code], ASYCUDA World verifies that the guarantee belongs to (or is authorized for) the #strong[Principal] declared in Box 50.
+ #strong[Box 52 vs. Box 47 (`calculation-of-taxes`) & Box B (`accounting-details` --- B - Accounting Details):]
  - The total suspended duties and taxes calculated across all item lines in Box 47 (`MP = "0"`) determine the required #strong[Guarantee Amount (KHR)] displayed in Box B (#strong[B - Accounting Details]). The guarantee referenced in Box 52 must have an available unencumbered ceiling greater than or equal to that #strong[Guarantee Amount (KHR)].
+ #strong[Box 52 vs. Box D (`control-by-office-of-destination` --- D - Control by Office of Destination):]
  - The transit security encumbered under Box 52 / Box B remains locked until the #strong[Office of Destination] (Box 53) inspects the seals, confirms complete arrival of the goods, and records the transit discharge in #strong[Box D].
+ #strong[Distinction Between Box 52 and Box 48 (`deferred-payment` --- 48 - Deferred Payment):]
  - Box 52 secures #strong[suspended duties during a transit movement] (`IM 8` / `TR 8`), whereas Box 48 references a #strong[prepayment or deferred credit account used to pay final assessed duties] (`MP = "1"`).

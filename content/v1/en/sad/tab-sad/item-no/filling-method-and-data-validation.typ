=== Item Number
#strong[Item Number] is a system-generated, read-only integer field (`number`):

+ #strong[System Generation:]
  - The first commodity item in any SAD declaration is automatically assigned `1`.
  - Each subsequent item added to the declaration is assigned the next consecutive integer (`2`, `3`, `4`, etc.) without gaps.
+ #strong[Data Type & Technical Validation:]
  - #strong[Data Type:] Positive integer (`number`, $gt.eq 1$).
  - #strong[Sequence Continuity:] Item numbers within a declaration must form a continuous sequence from `1` up to `Total Number of Items` in `Box 5 - Items`. Zero (`0`), negative numbers, decimals, or duplicate item numbers are invalid.
+ #strong[Pre-Submission Check (When Preparing XML/Spreadsheet Uploads or Editing Multi-Item Declarations):]
  - If importing item lines into ASYCUDA World from an external XML/Excel template, ensure that #strong[Item Number] starts at `1` and increments by `1` without gaps or duplicates.
  - If you delete an item line in the middle of a multi-item draft declaration, verify that all item-specific entries in `Box 44`, #strong[Attached Document], #strong[Vehicles], #strong[CVDS], and #strong[Write Off] remain aligned with the updated #strong[Item Number] sequence.

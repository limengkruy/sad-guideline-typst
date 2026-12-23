=== Step-by-Step Filling Method
+ #strong[Bank Code & Bank Name:]
  - Select the commercial bank code from the ASYCUDA World bank reference list (`F9`) in #strong[Bank Code] (e.g., `ABA`, `ACLB`, `CANB`, `FTB`, `JTRB`, `MAYB`).
  - Verify that #strong[Bank Name] auto-populates with the official registered name of the commercial bank.
+ #strong[Terms of Payment Code & Payment Terms Description:]
  - Select the numeric payment method code in #strong[Terms of Payment Code] (e.g., `1` for Letter of Credit `L/C`, `2` for Telegraphic Transfer `T/T`, `3` for Cash, `4` for Documentary Collection `D/P` or `D/A`).
  - Confirm that #strong[Payment Terms Description] displays the corresponding payment method text.
+ #strong[Bank Branch Code:]
  - Enter or select the branch code in #strong[Bank Branch Code] (e.g., `001` for Head Office / Main Branch) if applicable.
+ #strong[Bank File / L/C Reference:]
  - Type the exact Letter of Credit (`L/C`) reference number, bank remittance slip number, or bank guarantee reference in #strong[Bank File / L/C Reference] (e.g., `LC-2026-004892` or `TT-ABA-202609184`).

=== Data Validation Rules
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-field Title], [Data Type], [Format / Length], [Validation Rule],),
    table.hline(),
    [#strong[Bank Code]], [`text`], [2 to 10 alphanumeric characters], [Must exist in the active ASYCUDA World Bank Reference Table (`BNK.TAB`) when entered.],
    [#strong[Terms of Payment Code]], [`number`], [1 to 2 digits (`1`--`99`)], [Must match a valid numeric payment terms code in the ASYCUDA World reference table.],
    [#strong[Payment Terms Description]], [`text`], [Up to 35 characters], [Auto-populated from the payment terms table or entered as descriptive text.],
    [#strong[Bank Name]], [`text`], [Up to 50 characters], [Auto-populated from the Bank Reference Table (`BNK.TAB`).],
    [#strong[Bank Branch Code]], [`text`], [Up to 10 alphanumeric characters], [Optional/conditional branch identifier associated with the selected #strong[Bank Code].],
    [#strong[Bank File / L/C Reference]], [`text`], [Up to 35 alphanumeric characters], [Free-text reference string (`A-Z`, `0-9`, `-`, `/`). Required when payment is by Letter of Credit (`L/C`).],
  )]
  , kind: table
  )

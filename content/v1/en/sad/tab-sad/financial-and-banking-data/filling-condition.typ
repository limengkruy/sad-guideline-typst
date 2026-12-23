#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-field Title], [Condition], [Applicable Regimes & Scenarios],),
    table.hline(),
    [#strong[Bank Code]], [#strong[Conditional / Optional]], [Required when commercial payment is settled through a licensed bank in Cambodia (e.g., under a Documentary Letter of Credit `L/C`, Bank Guarantee, or required trade finance monitoring) or when mandated by GDCE instructions. Optional/blank for non-commercial shipments without financial settlement.],
    [#strong[Terms of Payment Code]], [#strong[Conditional / Mandatory for Commercial Sales]], [Required when commercial payment terms are declared in Box 28 (e.g., `1` = Letter of Credit L/C, `2` = Telegraphic Transfer T/T, `3` = Cash).],
    [#strong[Payment Terms Description]], [#strong[Auto-populated]], [Automatically populated by ASYCUDA World based on the selected #strong[Terms of Payment Code], or entered manually if authorized.],
    [#strong[Bank Name]], [#strong[Auto-populated]], [Automatically populated by ASYCUDA World when a valid #strong[Bank Code] is selected.],
    [#strong[Bank Branch Code]], [#strong[Conditional / Optional]], [Entered when a specific branch of the commercial bank is designated for the transaction.],
    [#strong[Bank File / L/C Reference]], [#strong[Conditional]], [Mandatory when #strong[Terms of Payment Code] is `1` (Letter of Credit `L/C`) or when a bank remittance / guarantee reference number is available at the time of declaration.],
  )]
  , kind: table
  )

=== Scenario-Specific Rules
+ #strong[Commercial Imports/Exports Paid via Letter of Credit (`L/C`):]
  - Select the issuing/advising bank's #strong[Bank Code], select `1` in #strong[Terms of Payment Code], verify the auto-populated #strong[Bank Name] and #strong[Payment Terms Description], enter the #strong[Bank Branch Code] (if applicable), and enter the exact `L/C` number in #strong[Bank File / L/C Reference].
+ #strong[Commercial Imports/Exports Paid via Telegraphic Transfer (`T/T`):]
  - Select the remitting/receiving bank's #strong[Bank Code], select `2` in #strong[Terms of Payment Code], and enter the bank remittance reference or contract payment reference in #strong[Bank File / L/C Reference] if available.
+ #strong[Free-of-Charge Shipments, Diplomatic Goods, and Humanitarian Aid:]
  - Where no financial settlement occurs (e.g., Box 24 Nature of Transaction is `30` for gifts/grants/samples), Box 28 may be left blank or completed with the non-payment code if applicable.

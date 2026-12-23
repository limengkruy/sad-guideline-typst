== Frequent Issues on the Information Page and How to Resolve Them
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Issue / Error Symptom], [Root Cause], [Corrective Action],),
    table.hline(),
    [#strong[Declarant attempts to type a permit number ONLY in `Declaration Remarks & Instructions` instead of `tab-attached-document` and Box 44]], [The customs broker wrote the CNSW import permit or Certificate of Origin number as free text on the Information Page, but omitted it from Box 44 and the #strong[Attached Document Tab] (`tab-attached-document`).], [Free text in #strong[Declaration Remarks & Instructions] does #strong[not] satisfy ASYCUDA World's automated document validation rules. Always register mandatory permits, licenses, and C/Os in #strong[Box 44] and #strong[`tab-attached-document`], and use `Declaration Remarks & Instructions` only for supplementary narrative explanations.],
    [#strong[Attempting to manually edit read-only header fields (`Registration Number`, `Assessment Number`, `Number of Items`) on the Information Page]], [The 18 header fields on the Information Page are read-only mirrors of the main SAD header (`Boxes A, 1, 5, 7, 14, and B`).], [Make any necessary pre-registration changes to the office code, regime, or declarant reference directly on the main #strong[SAD Tab (`tab-sad`)]. The Information Page header will update automatically.],
    [#strong[Post-Entry Amendment rejected by supervising officer due to missing explanation]], [A post-clearance amendment (`Post Entry Amendment Number >= 1`) was submitted in ASYCUDA World, but #strong[Declaration Remarks & Instructions] was left blank without citing the GDCE authorization reference or reason for amendment.], [Whenever processing a Post-Entry Amendment, enter a complete audit note in #strong[Declaration Remarks & Instructions] stating the GDCE approval letter number, date, fields amended, and any resulting tax difference.],
    [#strong[Contradiction between `Declaration Remarks & Instructions` and Main SAD Boxes]], [Copy-pasting an old declaration template left outdated notes in `Declaration Remarks & Instructions` (e.g., referencing a `2024` Master List or a different vessel/container number).], [When cloning or reusing a previous SAD XML/template in ASYCUDA World, always inspect and clear or update #strong[Declaration Remarks & Instructions] on `tab-information` before lodging the new declaration.],
  )]
  , kind: table
  )

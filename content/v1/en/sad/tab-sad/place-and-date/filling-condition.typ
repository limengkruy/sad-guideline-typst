== Strictly Mandatory on Every SAD
All 4 sub-fields of #strong[Box 54 (Place and Date / Declarant Signature)] are #strong[strictly mandatory] across all customs declaration models (`IM`, `EX`, and `TR` in #strong[Box 1]) and all customs procedures (#strong[Box 37]). No SAD can be registered in #strong[ASYCUDA World] without a complete and valid Box 54.

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Sub-Field Title], [Entry Method], [Mandatory Condition],),
    table.hline(),
    [#strong[`Place and Date of Declaration`]], [#strong[Auto-Populated / Manual]], [Mandatory on all SADs; must state the submission date (`DD/MM/YYYY`, optionally preceded by the city/port location) matching the SAD lodgement date.],
    [#strong[`Authorized Declarant / Broker Signatory Name`]], [#strong[Auto-Populated / Manual]], [Mandatory on all SADs; must be the full name of the accredited customs broker representative or authorized company declarant registered with GDCE under the #strong[Box 14] entity.],
    [#strong[`Declarant Telephone Number`]], [#strong[Manual / Profile Default]], [Mandatory on all SADs; must be a reachable Cambodian telephone number (`+855 ...` or `0...`) for operational customs communication.],
    [#strong[`Declarant ASYCUDA Username`]], [#strong[System-Generated (Locked)]], [Automatically populated by #strong[ASYCUDA World] from the active authenticated login session of the user lodging the declaration.],
  )]
  , kind: table
  )

#divider()

== Sub-Field Conditions
=== Place and Date of Declaration
Must reflect the actual date the SAD is lodged for registration in #strong[Box A].

=== Authorized Declarant / Broker Signatory Name
Must identify an individual holding a valid, unexpired GDCE Declarant / Customs Broker ID card linked to the declarant company in #strong[Box 14]. Unlicensed clerks or third parties are prohibited from signing Box 54.

=== Declarant Telephone Number
Must be an active phone number of the signatory or customs clearance supervisor capable of responding to customs queries and attending physical inspections under #strong[Article 52 of the Law on Customs].

=== Declarant ASYCUDA Username
Each accredited declarant/broker user is issued a personal, non-transferable ASYCUDA World username by GDCE. Sharing login credentials with unauthorized persons is a violation of GDCE security regulations.

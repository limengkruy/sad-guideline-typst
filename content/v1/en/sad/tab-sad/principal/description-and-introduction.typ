== Purpose and Scope
#strong[Box 50 (Principal (Transit))] on the Single Administrative Document (SAD) in the #strong[ASYCUDA World] system identifies the #strong[Transit Principal]---the registered legal entity or person who undertakes full legal and financial responsibility for a #strong[Customs Transit operation (`IM 8` / `TR 8`)]---together with their authorized representative's name, place of signature, and date of signature, in accordance with #strong[Articles 27, 28, and 43 of the Law on Customs (2007)] and #strong[Prakas No. 1447 MEF.BK].

In any customs transit movement (whether national transit from a border entry port such as Sihanoukville Autonomous Port `KHSHV02` or Bavet `KHBAV01` to an inland clearance depot `ICD` or Special Economic Zone `SEZ`, or international transit across the territory of Cambodia under the ASEAN Customs Transit System `ACTS` or bilateral transit agreements), import duties and taxes are suspended while the cargo travels under customs seal. By completing and signing #strong[Box 50], the #strong[Transit Principal] binds themselves (and their customs guarantee in #strong[Box 52 / Box B]) to:

+ Present the goods intact, with customs seals unbroken, and the accompanying transit SAD at the #strong[Customs Office of Destination (Box 53)] within the prescribed time limit and along the designated transit route (#strong[Box 51]); and
+ Pay all applicable customs duties, excise taxes, VAT, and statutory penalties immediately if the goods are lost, diverted, or tampered with en route.

#divider()

== Overview of the 5 Sub-Fields
=== Principal Identification Code
- #strong[Data Type]: Alphanumeric code (`text`, registered TIN or GDCE transit principal/carrier code)
- #strong[Function]: Uniquely identifies the licensed transit operator, carrier, customs broker, or importer/exporter acting as the legally bound Principal for the transit movement.

=== Principal Name & Address
- #strong[Data Type]: Text (`text`)
- #strong[Function]: Auto-populated registered company name and business address of the Transit Principal based on `Principal Identification Code` (or entered manually where permitted).

=== Authorized Representative Name
- #strong[Data Type]: Text (`text`)
- #strong[Function]: Full name of the authorized natural person (licensed customs broker representative, company director, or transit operations manager) legally empowered to sign the transit undertaking on behalf of the Principal.

=== Place of Transit Declaration Signature
- #strong[Data Type]: Text (`text`, city/port/border location name)
- #strong[Function]: Records the geographical place (typically the city or port of the Customs Office of Departure in #strong[Box C / Box 29]) where the transit undertaking is signed.

=== Date of Transit Declaration Signature
- #strong[Data Type]: Date string (`text`, format `DD/MM/YYYY`)
- #strong[Function]: Records the date on which the Transit Principal or their authorized representative signed the transit declaration.

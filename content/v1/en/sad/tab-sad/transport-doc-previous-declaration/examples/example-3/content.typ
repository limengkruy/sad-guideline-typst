=== Example 3: Invalid Missing Transport Document and Malformed Date (`example3.json`)
#strong[Scenario (Invalid Input):] A declarant leaves #strong[Transport Document / Previous Declaration No.] empty `""`, enters an invalid date `"2026-99-99"` in #strong[Transport Document Issue Date], and enters an invalid line indicator `"-99"` in #strong[Split / Line Indicator (S/L)]. ASYCUDA World rejects the declaration because a valid manifest waybill or previous declaration reference is mandatory for every item.

- #strong[Transport Document / Previous Declaration No.:] `""` #emph[\(Invalid --- mandatory field)]
- #strong[Transport Document Issue Date:] `2026-99-99` #emph[\(Invalid date format)]
- #strong[Split / Line Indicator (S/L):] `-99` #emph[\(Invalid indicator)]

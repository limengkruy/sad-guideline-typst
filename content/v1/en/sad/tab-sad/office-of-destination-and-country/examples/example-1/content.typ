=== Example 1: Inland National Transit from Sihanoukville Port to Phnom Penh SEZ (`example1.json`)
#strong[Scenario:] A QIP manufacturer located in the Phnom Penh Special Economic Zone imports a 40-foot container of electronic components arriving by sea at Sihanoukville Autonomous Port (`KHSHV`). The customs broker lodges an inland transit SAD (`IM 8`, `CPC 8000 000`) at `KHSHV` to move the sealed container under customs control to the Phnom Penh SEZ Customs Office (`KHPSEZ`).

- #strong[Office of Destination Code:] `"KHPSEZ"`
- #strong[Office of Destination Name:] `"ការិយាល័យគយ និងរដ្ឋាករតំបន់សេដ្ឋកិច្ចពិសេសភ្នំពេញ"`
- #strong[Country of Destination Office Code:] `"KH"`

#strong[Why this is correct:] Selecting `"KHPSEZ"` routes the electronic transit record in ASYCUDA World to the Phnom Penh SEZ Customs Office, where customs officers will inspect the seal upon arrival, endorse Box D, and allow the QIP factory to lodge its final import declaration.

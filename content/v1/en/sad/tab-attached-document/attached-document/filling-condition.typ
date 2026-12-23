Completion of the #strong[SAD - Attached Document] tab is #strong[mandatory] for all commercial import, export, warehousing, and transit declarations in ASYCUDAWorld. ASYCUDAWorld dynamically generates required document rows in #strong[Attached Supporting Documents List] based on the regime declared in #strong[Box 1 / Box 37], the mode of transport in #strong[Box 25], the HS/AHTN tariff code in #strong[Box 33], and the preference code in #strong[Box 36].

#divider()

== Summary Condition Matrix
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sub-Element Group], [Declaration Header Documents (`Associated Item Number = 0`)], [Item-Specific Regulatory / Origin Documents (`Associated Item Number >= 1`)], [License / Quota Write-Off Permits (QIP / NSW e-Permits)],),
    table.hline(),
    [#strong[Customs Office Code, Customs Office Name, Model of Declaration, General Regime]], [#strong[System-Populated] (From Box A & Box 1)], [#strong[System-Populated] (From Box A & Box 1)], [#strong[System-Populated]],
    [#strong[Registration Year, Registration Serial, Registration Number, Registration Date]], [#strong[System-Generated] (Upon Registration)], [#strong[System-Generated] (Upon Registration)], [#strong[System-Generated]],
    [#strong[Declarant Reference Year, Declarant Reference Number]], [#strong[System-Populated] (From Box 7)], [#strong[System-Populated] (From Box 7)], [#strong[System-Populated]],
    [#strong[Assessment Year, Assessment Serial, Assessment Number, Post Entry Amendment Number, Assessment Date]], [#strong[System-Generated] (Upon Assessment)], [#strong[System-Generated] (Upon Assessment)], [#strong[System-Generated]],
    [#strong[Number of Items, Declarant Code, Declarant Name]], [#strong[System-Populated] (From Box 5 & Box 14)], [#strong[System-Populated] (From Box 5 & Box 14)], [#strong[System-Populated]],
    [#strong[Associated Item Number]], [#strong[Mandatory] (`0` for header-level documents)], [#strong[Mandatory] (`1..999` matching Box 32)], [#strong[Mandatory] (`1..999` matching Box 32)],
    [#strong[Attached Document Code & Attached Document Type Name]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Mandatory]],
    [#strong[Attached Document Reference Number]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Mandatory] (Must match active NSW / CDC license ID)],
    [#strong[Attached Document Issue Date]], [#strong[Mandatory]], [#strong[Mandatory]], [#strong[Mandatory]],
    [#strong[License / Permit Line Item Number & License Item Description]], [#strong[Not Applicable] (`0` / Blank)], [#strong[Not Applicable] unless quota-controlled], [#strong[Mandatory]],
    [#strong[License Written-Off Value Amount & License Deduction Unit of Measurement]], [#strong[Not Applicable] (`0` / Blank)], [#strong[Not Applicable] unless quota-controlled], [#strong[Mandatory]],
    [#strong[Attached Supporting Documents List]], [#strong[Mandatory] (At least core commercial & transport docs)], [#strong[Mandatory] (All tariff/regime-triggered docs)], [#strong[Mandatory]],
  )]
  , kind: table
  )

#divider()

== Detailed Condition Rules
=== 1. Core Mandatory Documents for All Commercial Declarations
Every commercial import (`IM 4`, `IM 5`, `IM 6`, `IM 7`) or export (`EX 1`, `EX 2`, `EX 3`) declaration must register at minimum:

- #strong[Commercial Invoice] (e.g., code `001` / `380`);
- #strong[Packing List] (e.g., code `002` / `271`);
- #strong[Transport Document] matching the mode of transport in Box 25: Bill of Lading (`705`), Air Waybill (`740`), or Road Transport Manifest / Waybill (`730`).

=== 2. Conditional Documents Triggered by Preferential Origin (Box 36)
- Whenever a preferential tariff code is claimed in #strong[Box 36] (such as `AFTA` / ATIGA, `ACFTA`, `AKFTA`, `AJCEP`, `AANZFTA`, `RCEP`, `CCFTA`, or `CKFTA`), the corresponding #strong[Certificate of Origin (C/O)] code (`Form D`, `Form E`, `Form AK`, `Form AJ`, `Form AANZ`, `Form RCEP`, `Form CCFTA`, etc.) is #strong[mandatory] for that item (`Associated Item Number >= 1`), along with its exact reference number and issuance date.

=== 3. Conditional Documents Triggered by Special Regimes & Reliefs (Box 37)
- When a special duty exemption or relief procedure is claimed in #strong[Box 37]---such as a Qualified Investment Project (`QIP`) import under the Council for the Development of Cambodia (`CDC`), diplomatic relief, government-borne tax (`State Charge`), or Special Economic Zone (`SEZ`) admission---the corresponding #strong[CDC Master List], #strong[Ministry of Economy and Finance (MEF) Authorization Letter], or #strong[Diplomatic Protocol Note] is #strong[mandatory].

=== 4. Conditional Documents Triggered by Regulated HS Codes (Box 33 --- Prohibited & Restricted Goods)
- When the 8-digit AHTN code in #strong[Box 33] falls under the Sub-Decree on Prohibited and Restricted Goods (for example, pharmaceuticals, medical devices, agricultural chemicals, live animals/plants, food products, telecommunications equipment, petroleum, or industrial precursors), the relevant #strong[Import/Export Permit or SPS Certificate] issued via the #strong[Cambodia National Single Window (NSW)] by the competent ministry (`MoH`, `MAFF`, `MOC`, `MME`, `MPTC`, `MoE`) is #strong[mandatory], including the #strong[License / Permit Line Item Number], #strong[License Written-Off Value Amount], and #strong[License Deduction Unit of Measurement].

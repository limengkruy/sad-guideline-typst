Box 27 (#strong[27 - Place of Loading/Discharge]) of the Single Administrative Document (SAD) in Cambodia's ASYCUDA World system identifies the exact port, airport, inland clearance depot (ICD), or border crossing point where the goods are physically loaded onto the active means of transport (for export declarations) or discharged/unloaded from the active means of transport (for import declarations).

=== Sub-fields Overview
+ #strong[Place of Loading/Discharge Code] (`text`):
  - A 5-character standard United Nations Code for Trade and Transport Locations (#strong[UN/LOCODE]) or national customs location code (composed of the 2-letter ISO 3166-1 alpha-2 country code `KH` followed by a 3-letter location identifier, such as `KHKOS` for Sihanoukville Port or `KHPNH` for Phnom Penh).
+ #strong[Place of Loading/Discharge Name] (`text`):
  - The full human-readable name of the port, airport, dry port, or border checkpoint corresponding to the selected location code (auto-populated by ASYCUDA World or entered manually when authorized).

=== Purpose and Operational Role
- #strong[Port & Terminal Control:] Enables the General Department of Customs and Excise (GDCE) and port/airport authorities to reconcile the SAD declaration against cargo manifest records (Sea/Air Manifest or Land Border Cargo Report) at the specific point of unloading or loading.
- #strong[Trade Logistics & Route Verification:] Confirms the physical entry or exit hub within Cambodia in correlation with Box 25 (#strong[25 - Mode of Transport at the Border]), Box 26 (#strong[26 - Inland Mode of Transport]), and Box 29 (#strong[29 - Office of Entry/Exit]).
- #strong[Risk Management & Selectivity:] Supports location-based risk profiling and physical inspection scheduling at the designated discharge terminal or loading facility.

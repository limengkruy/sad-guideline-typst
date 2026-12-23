#block[
#block[
Important

]
#strong[Cambodia National Single Window (NSW) & Automated Quota Write-Off:] When an import/export permit, Sanitary/Phytosanitary (SPS) certificate, or QIP CDC Master List is issued electronically through the #strong[Cambodia National Single Window (NSW)] (`nsw.gov.kh`), its data is transmitted directly to ASYCUDAWorld. Declarants must enter the exact NSW permit reference number in #strong[Attached Document Reference Number] and complete #strong[License / Permit Line Item Number], #strong[License Written-Off Value Amount], and #strong[License Deduction Unit of Measurement] so ASYCUDAWorld can validate and deduct the shipment balance in real time.

]

#divider()

== Key Operational Guidelines
+ #strong[Header-Level (`0`) vs. Item-Level (`1..N`) Document Attachment:]

  - Documents that cover the entire declaration without item-specific tariff triggers---such as a single master Commercial Invoice (`001`), Packing List (`002`), Bill of Lading (`705`), or Insurance Policy (`004`)---may be registered with #strong[Associated Item Number] = `0`.
  - Documents required by a specific item's tariff classification (`Box 33`), preference claim (`Box 36`), or extended procedure code (`Box 37`)---such as Certificates of Origin (`Form D`, `Form E`, `Form RCEP`), QIP Master Lists (`851`), or ministry import permits (`852`--`856`)---must be linked to the specific #strong[Associated Item Number] (`1`, `2`, etc.).

+ #strong[Partial Shipments Against Multi-Shipment Permits / Master Lists:]
  When a QIP Master List or import license covers multiple shipments over a 6-month or 12-month validity period, ASYCUDAWorld tracks the cumulative #strong[License Written-Off Value Amount] across all registered declarations. Once the remaining balance on a #strong[License / Permit Line Item Number] reaches zero (or the permit expires), further declarations referencing that permit line item are automatically blocked.

+ #strong[Post-Entry Amendments (`Post Entry Amendment Number > 0`):]
  If a post-clearance amendment modifies the quantity or value of a quota-controlled item, the #strong[License Written-Off Value Amount] on the #strong[SAD - Attached Document] tab is adjusted accordingly under the incremented #strong[Post Entry Amendment Number].

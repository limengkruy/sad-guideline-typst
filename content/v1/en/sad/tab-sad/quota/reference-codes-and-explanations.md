## Structure of Quota Reference Codes in ASYCUDA World

Unlike static ISO country or currency tables, **Quota Reference Codes** in Box 39 are dynamically maintained in the ASYCUDA World Quota Management table by the General Department of Customs and Excise (GDCE) for specific tariff years, bilateral treaties, or enterprise allocations.

###Quota Reference Code Patterns

| Code Pattern / Value | Category | Explanation and Usage |
| :--- | :--- | :--- |
| `""` *(Blank / Empty)* | **No Tariff Quota (Default)** | Used for over 99% of SAD item lines where the commodity is cleared under standard MFN tariff rates, non-quota FTA preferences (`ATIGA`, `ACFTA`, `RCEP`, etc.), or standard investment incentives (`Box 37`). |
| `TRQ-XXXX-YYYY` *(or GDCE Tariff Order Number)* | **FTA / WTO Tariff-Rate Quota (TRQ)** | Identifies a specific annual tariff-rate quota order number published by the Ministry of Economy and Finance (MEF) and GDCE under a trade agreement, where imports up to the ceiling receive an in-quota tariff rate. |
| `Q-HFC-YYYY-NNN` *(Illustrative Enterprise Quota Format)* | **Controlled Substance / Environmental Import Quota** | Reference code for annual importer quotas allocated for hydrofluorocarbons (HFCs) / refrigerants or other quantitatively capped commodities when linked to an ASYCUDA quota ledger. |
| `EXP-Q-YYYY-NNN` *(Illustrative Export Quota Format)* | **Regulated Export Quota** | Used only when a specific commodity is subject to a statutory national or bilateral export quota ceiling tracked via Box 39. |

## Distinction Between Box 39 Quota, Box 37 National Procedure, and CNSW License Write-Off

Declarants frequently confuse **Box 39 (Quota)** with other quantity-tracking mechanisms in ASYCUDA World. The table below clarifies the distinction:

| Mechanism | Primary SAD Location | Purpose |
| :--- | :--- | :--- |
| **Tariff Quota (`Box 39`)** | `Box 39 - Quota Reference Code` | Tracks quantitative ceilings for **tariff-rate quotas (TRQs)** or specific ASYCUDA quota ledgers that directly govern in-quota vs. out-of-quota tariff calculation on an item line. |
| **QIP / Master List Duty Exemption (`Box 37` + `Write-Off Tab`)** | `Box 37 (4000 032)` + `Attached Document Tab` + `Write-Off Tab` | Tracks the approved import quantities of raw materials, production inputs, and machinery on a QIP Master List issued by the Council for the Development of Cambodia (CDC) and approved via CNSW. Usually leaves Box 39 blank (`""`). |
| **Single-Use / Multiple-Use Import Permits (`CNSW`)** | `Attached Document Tab` (`tab-attached-document`) + `Write-Off Tab` | Tracks ministerial permits and licenses (e.g., MAFF, MoH, MME, TRC permits) transmitted electronically via the Cambodia National Single Window (CNSW). Usually leaves Box 39 blank (`""`). |

## Purpose and Scope

**Box 54 (Place and Date / Declarant Signature)** on the Single Administrative Document (SAD) in the **ASYCUDA World** system is the **final mandatory legal attestation, electronic authentication, and declarant signatory block** on every customs declaration (`IM`, `EX`, and `TR`), in accordance with **Articles 29–33 and 73–75 of the Law on Customs (2007)**, **Prakas No. 1447 MEF.BK**, and **Prakas No. 788 MEF** on Customs Brokers.

Under Cambodian customs law, lodging and registering a SAD in **ASYCUDA World** constitutes a binding legal declaration to the General Department of Customs and Excise (`GDCE`). By completing **Box 54** under their authenticated personal `Declarant ASYCUDA Username` (and signing/stamping the printed SAD where required), the **Authorized Declarant or Licensed Customs Broker Signatory** formally certifies that:
1. All particulars declared across the General Segment, Item Segment, Valuation Note, and Auxiliary Tabs are **true, complete, and accurate**;
2. All attached and scanned supporting commercial invoices, packing lists, transport documents, certificates of origin, and regulatory permits (**Box 44 / Attached Document / Scanned Document**) are **authentic and unaltered**; and
3. The declarant and the importer/exporter accept full joint and several legal and financial responsibility for any inaccuracies, omissions, or customs offenses.

---

## Overview of the 4 Sub-Fields

### Place and Date of Declaration

- **Data Type**: Text / Date string (`text`, e.g., `"PHNOM PENH, 22/10/2026"` or `"22/10/2026"`)
- **Function**: Records the geographical place and official date on which the declarant completes and submits the SAD for registration.

### Authorized Declarant / Broker Signatory Name

- **Data Type**: Text (`text`)
- **Function**: Records the full legal name (and broker card/license reference where applicable) of the accredited natural person signing and submitting the SAD on behalf of the Declarant entity named in **Box 14**.

### Declarant Telephone Number

- **Data Type**: Text (`text`)
- **Function**: Records the active direct mobile or office telephone number of the signatory declarant/broker so customs officers can contact them immediately regarding documentary queries, selectivity notifications, or physical inspection scheduling.

### Declarant ASYCUDA Username

- **Data Type**: Alphanumeric string (`text`)
- **Function**: System-populated personal **ASYCUDA World User Account ID** of the logged-in declarant/broker who created, validated, and registered the SAD, forming an immutable electronic audit trail.

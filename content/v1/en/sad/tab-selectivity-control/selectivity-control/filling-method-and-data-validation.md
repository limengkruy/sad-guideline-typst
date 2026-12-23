This section describes the operational workflow for viewing and completing the **SAD - Selectivity Control** tab in ASYCUDAWorld for both declarants and customs officers, along with field-level validation rules.

---

## Step-by-Step Operational Workflow

### A. For Customs Declarants / Brokers
1. After registering the SAD (`Registration Serial = C`, `Registration Number` assigned), open the **Selectivity Control** tab.
2. Check **Assigned Selectivity Lane Color**:
   - **`GREEN` or `BLUE`:** Verify that **Assessment Number (`A`)** and **Assessment Date** have been generated automatically. Proceed directly to e-Payment of duties/taxes and cargo release.
   - **`YELLOW`:** Monitor the **Selectivity Control Log & Findings Grid** for documentary verification progress or electronic queries from the assigned Verification Officer. Once the officer completes the review and re-routes the lane to `GREEN`, the **Assessment Number (`A`)** is generated.
   - **`RED`:** Coordinate with the terminal operator and the assigned Customs Physical Inspection / X-Ray team at the **Location of Goods (`Box 30`)** to position the container(s) or cargo for inspection. Once physical inspection is completed and the officer re-routes the declaration to `GREEN`, proceed to duty payment and gate exit.

### B. For Authorized Customs Officers (Verification & Inspection Teams)
1. Open the registered declaration assigned in the officer workload queue and navigate to the **Selectivity Control** tab.
2. Review the risk criteria and inspection instructions displayed in **Selectivity Control Log & Findings Grid**.
3. Conduct the required documentary check (`YELLOW`) or physical/X-ray examination (`RED`).
4. Record the complete inspection findings, X-ray image reference, container seal numbers checked, and compliance conclusion in **Selectivity Control Log & Findings Grid**.
5. To release or escalate the declaration, enter a clear, concise official explanation in **Re-routing Justification** and execute the re-routing action (`YELLOW → GREEN`, `RED → GREEN`, or `YELLOW → RED`).

---

## Field-Level Data Validation Table

| Sub-Element | Data Type | Format / Length | Validation Rule |
| :--- | :--- | :--- | :--- |
| **Customs Office Code** | Text | 5 uppercase alphanumeric (`[A-Z0-9]{5}`) | Read-only; synchronized with Box A. |
| **Customs Office Name** | Text | Up to 50 characters | Read-only; auto-populated from Customs Office Code. |
| **Model of Declaration** | Text | 2 uppercase letters (`IM`, `EX`, etc.) | Read-only; synchronized with Box 1. |
| **General Regime** | Text | 1 digit (`1`–`9`) | Read-only; synchronized with Box 1. |
| **Registration Year** | Number | 4-digit year (`YYYY`) | System-generated upon registration. |
| **Registration Serial** | Text | 1 uppercase letter (`C`, etc.) | System-generated upon registration. |
| **Registration Number** | Number | Integer `(1..999999)` | System-generated sequential registration number. |
| **Registration Date** | Text | Date (`DD/MM/YYYY`) | System-generated registration date. |
| **Declarant Reference Year** | Number | 4-digit year (`YYYY`) | Synchronized with Box 7. |
| **Declarant Reference Number** | Text | Up to 35 characters | Synchronized with Box 7. |
| **Assessment Year** | Number | 4-digit year (`YYYY`) | System-generated upon assessment (`0` while pending in `YELLOW`/`RED`). |
| **Assessment Serial** | Text | 1 uppercase letter (`A`, etc.) | System-generated upon assessment. |
| **Assessment Number** | Number | Integer `(1..999999)` | System-generated sequential assessment number. |
| **Post Entry Amendment Number** | Number | Integer `(0..99)` | `0` for initial assessment; increments for post-entry amendments. |
| **Assessment Date** | Text | Date (`DD/MM/YYYY`) | System-generated assessment date. |
| **Number of Items** | Number | Integer `(1..999)` | Synchronized with Box 5. |
| **Re-routing Justification** | Text | Up to 250 characters | Mandatory whenever a declaration is re-routed between selectivity lanes; restricted to authorized customs officer profiles. |
| **Declarant Code** | Text | Alphanumeric code | Synchronized with Box 14. |
| **Declarant Name** | Text | Up to 70 characters | Synchronized with Box 14. |
| **Assigned Selectivity Lane Color** | Text | `GREEN`, `BLUE`, `YELLOW`, or `RED` | System-assigned upon registration; updated only through an authorized re-routing transaction. |
| **Selectivity Control Log & Findings Grid** | List / Array | Structured audit log entries | Records rule code, lane assigned, officer ID, timestamp, inspection findings, and re-routing history. |

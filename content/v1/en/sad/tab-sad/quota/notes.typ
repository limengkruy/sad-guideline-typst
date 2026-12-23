== Best Practices for Customs Brokers and Declarants
+ #strong[Splitting Shipments That Exceed Remaining Quota Balance:]

  - ASYCUDA World cannot apply an in-quota tariff rate to part of a single SAD item line and an out-of-quota tariff rate to the remainder of the #strong[same] item line.
  - If a consignment of `50,000 kg` arrives when the importer has only `30,000 kg` of quota balance remaining under #strong[Quota Reference Code] in Box 39, the customs broker must declare #strong[two separate item lines] on the SAD:
    - #strong[Item 1:] `30,000 kg` with the #strong[Quota Reference Code] populated in Box 39 (assessed at the in-quota rate, reducing the quota balance to `0 kg`).
    - #strong[Item 2:] `20,000 kg` with Box 39 left blank `""` (assessed at the standard out-of-quota MFN or applicable FTA tariff rate).

+ #strong[First-Come, First-Served (FCFS) vs. Allocated Quotas:]

  - Global tariff-rate quotas administered on a #strong[first-come, first-served] basis are deducted at the moment the SAD is officially #strong[registered and assessed] in ASYCUDA World, not when a draft SAD is saved locally by the declarant.
  - Declarants should verify real-time quota availability immediately prior to registering the SAD.

+ #strong[Distinguishing Box 39 from QIP Master List Write-Offs:]

  - Under Cambodian customs practice, Qualified Investment Project (QIP) Master Lists (`Box 37 = 4000 032`) and Cambodia National Single Window (CNSW) electronic permits are linked via the #strong[Attached Document Tab] (`tab-attached-document`) and tracked in the #strong[Write-Off Tab] (`tab-write-off`). Do not enter CNSW permit numbers or QIP Master List numbers in Box 39 unless specifically instructed by a GDCE technical notice.

+ #strong[Post-Clearance Amendment and Quota Restoration:]

  - If a registered SAD that deducted a quota balance in Box 39 is subsequently cancelled or amended downward with official GDCE approval, customs officers must verify that the cancelled quantity is recredited to the quota ledger in ASYCUDA World before a replacement declaration is lodged.

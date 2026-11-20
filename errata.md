# Errata & Confirmed-Current Notes

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (October 2026), by Mikaël Meyer, MSc.

This page tracks two things:

1. **Errata** — anything in the book that turns out to be wrong, unclear, or overtaken by a Microsoft change.
2. **Confirmed-current notes** — facts that readers ask about most, re-verified against Microsoft Learn, so you can trust them without redoing the audit yourself.

## How this page is maintained

The book is not yet published, so this page is kept simple: it describes the **current** state of things and is updated directly as Microsoft changes land — no version archaeology. When you report or check an item, name your format:

- **Kindle** — First Edition (ebook)
- **Paperback** — First Edition, 696 pages
- **Hardcover** — First Edition, 504 pages

If you find an error, please open an issue in this repository with the format, the chapter, and the page or section.

## Changes since the First Edition text was finalized

Microsoft 365 changes weekly; these are the changes that overtook statements in the book after its text was finalized (checked November 2026):

- **AB-650 has left beta.** The book describes Exam AB-650 and its certification as being in beta. AB-650 (*Administering Microsoft 365 and AI Services*) is now a generally available exam, tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification, and its study guide publishes the outline officially (tenants and workloads 20–25%, governance and security 40–45%, AI services 35–40%; passing score 700). It remains an Associate-level pathway in its own right — not a renamed MS-102 and not a substitute for the retiring Administrator Expert credential. (Front matter, Chapters 15–16.)
- **The `memberOf` preview has ended.** Since November 3, 2026, dynamic groups, dynamic administrative units, and entitlement-management auto-assignment policies built on `memberOf` no longer update: membership is frozen at its last calculated state, and auto-assignment policies sit quarantined until the operator is removed from their rules. Nothing was deleted automatically — treat the frozen membership, not an error message, as the symptom. A migration path now exists for dynamic groups and administrative units: **MemberOf Next** (in preview) keeps the same rule syntax, processes membership on a twice-daily schedule, and requires Microsoft Entra ID Governance with Standard priority. Entitlement-management policies have no migration path — the operator must still be removed from their rules. (Chapter 3.)
- **Semi-Annual Enterprise Channel changed in July 2026.** Releases and feature updates are now monthly; a feature release is supported for one month, with a further two months of rollback to the previous feature release (an effective three-month window). The book's older description (feature updates twice a year, eight months of support) is superseded. (Chapter 2.)
- **Microsoft 365 Backup recovery windows are configurable.** Each backup policy now sets its own recovery window — Exchange: 3 months, 6 months, 1 year, or 2 years; SharePoint and OneDrive: 3 months, 6 months, or a whole number of years from 1 to 10 — with one year as the default for existing policies and content. The price (USD $0.15/GB/month), the included restores, and the 10-minute Exchange restore points are unchanged. (Chapter 2.)
- **DSPM for AI is now labelled "(classic)".** Microsoft presents the original Purview DSPM for AI experience as DSPM for AI (classic), alongside a newer Data Security Posture Management experience that is receiving the new features. The book's steps apply to the classic experience; the one-click policy names — including "DSPM for AI: Detect sensitive info added to AI sites" — are unchanged. (Chapter 16.)
- **Advanced hunting retention is now up to 90 days for ISOC-eligible tenants.** Chapter 10 describes Defender advanced hunting data as queryable for about 30 days. Since November 15, 2026, tenants with an eligible Integrated Security Operations Center (ISOC) licence (Microsoft Defender Suite, Microsoft 365 E5, or Microsoft 365 E7) receive up to 90 days of included retention for supported Defender data, extendable to 180 days; the ~30-day default still applies otherwise. (Chapter 10.)
- **Ignite 2026 agent governance (alongside Chapter 16).** Three November 2026 developments worth knowing: Copilot Studio **agent accounts** (Frontier preview) give an agent its own Entra ID and mailbox — and, in this preview, **one memory shared across everyone it works with**, which can surface summaries to users who cannot open the original files; there is no user opt-out, and shared memories are deleted after 28 days without interaction. The **MCP firewall** (preview, in Microsoft Entra Global Secure Access) inspects MCP tool calls to remote servers. And a caution: **Microsoft Perception** was announced as generally available at Ignite, but Microsoft Learn still documents it as a limited public preview — treat the GA headlines as ahead of the documentation.
- **Heads-up, as printed in the book:** Exam MS-102 and the Microsoft 365 Certified: Administrator Expert credential retire on **November 30, 2026**. After that date, read the book's MS-102 preparation guidance as a record of the MS-102 syllabus; the administration skills it teaches remain current practice.

## Confirmed current (checked November 2026)

The following facts were re-verified against Microsoft Learn and are the ones readers most often need to trust quickly. Microsoft's documentation remains the final authority.

| Fact | Confirmed | Notes |
|---|---|---|
| Exam MS-102 and the Microsoft 365 Certified: Administrator Expert credential retire on **November 30, 2026** | November 2026 | Stated in the front matter and Chapter 15. No November 2026 skills update changed MS-102. |
| MS-102 passing score is **700 / 1000**; the appointment is 120 minutes with **100 minutes** of exam time | October 2026 | Microsoft does not publish an exact question count. |
| The MS-102 domain weightings shown in the book's table come from the official study guide (tenant 25–30%, Entra identity 25–30%, Defender XDR 30–35%, Purview 10–15%); Microsoft's exam-details page displays **different** weightings for the same April 28, 2026 update (10–15% / 25–30% / 35–40% / 15–20%) | October 20, 2026 | Neither official page is treated as erroneous; the discrepancy is disclosed in the book. |
| **AB-650** (Administering Microsoft 365 and AI Services) is an official, generally available Microsoft exam, tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification | November 2026 | A relevant current pathway — **not** an identical replacement for MS-102 or the Administrator Expert credential. |
| Purview **Audit (Standard)** retains logs **180 days**; **Audit (Premium)** retains Exchange/SharePoint/OneDrive/Entra records **1 year** by default for E5-licensed users; reaching **10 years** requires the **10-Year Audit Log Retention add-on license** in addition to E5, assigned to the user who generated the record | October 20, 2026 | Corrected and qualified in Chapter 12 during the final revision pass. |
| `Get-MessageTrace` (legacy) was deprecated September 1, 2025; the book teaches the **V2** cmdlets. `Get-MessageTraceV2` requires the Exchange Online PowerShell V3 module **version 3.7.0 or later**, returns 1,000 results by default (maximum 5,000 via `-ResultSize`), and pages further back with `-StartingRecipientAddress` | October 20, 2026 | Chapter 6 and Appendix A. |
| The `memberOf` dynamic membership rule operator was a **preview** feature; its preview **ended on November 3, 2026**, and dynamic groups, dynamic administrative units, and entitlement-management policies still using it no longer update (Message Center MC1448379); MemberOf Next (preview, twice-daily processing, Entra ID Governance with Standard priority) is the documented migration path for dynamic groups and administrative units | November 2026 | Chapter 3. |
| **Entra Connect Sync** must be upgraded to version **2.6.84.0 or later** with application-based authentication by **April 7, 2027**, after which synchronization stops | October 2026 | Chapter 4. Check your version in Synchronization Service Manager → Help → About, or in the Entra admin center's Connect Health blade. |
| **Safe Attachments** action in the Standard and Strict preset security policies is **Block** | October 17, 2026 | Chapter 9. |
| **Defender for Office 365 Plan 1** has been included in Office 365 E3 / Microsoft 365 E3 since **July 1, 2026** | October 19, 2026 | Chapter 9. |

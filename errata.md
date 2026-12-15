# Errata & Confirmed-Current Notes

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (December 2026), by Mikaël Meyer, BBA, MSc.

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

The First Edition text was finalized on **December 14, 2026**, after a complete review of the book and two in-depth audits against Microsoft Learn. The November 2026 changes that earlier drafts of this page tracked as post-finalization news are now **in the book itself**: AB-650 generally available (tenants and workloads 20–25%, governance and security 40–45%, AI services 35–40%; passing score 700), the end of the `memberOf` preview and the MemberOf Next migration path, the Semi-Annual Enterprise Channel's move to monthly releases, configurable Microsoft 365 Backup recovery windows, DSPM for AI (classic), the ISOC advanced-hunting retention, and the Ignite 2026 agent-governance developments (agent accounts with shared memory, the MCP firewall). Nothing below corrects the printed text; these are the confirmed December 2026 developments readers ask about most, each already reflected in the book or flagged here with the caution it deserves.

- **Microsoft-provided SMS and voice authentication is retiring.** Delivery of SMS and voice codes by Microsoft is retired starting **February 1, 2027** for all users except Global Administrators and external users (internal guests are in scope for February 1), and on **July 1, 2027** for Global Administrators and external users. After the applicable date, a user whose only MFA method is SMS or voice is blocked at sign-in until they register a passkey — there is no opt-out. The retirement also applies to SSPR, with a tenant-specific 50-day grace period after the sign-in retirement date reaches your tenant, so do not calculate one universal SSPR cutoff from the sign-in dates. Organizations with a genuine telephony requirement can configure a telephony provider through Microsoft Security Store. (Chapter 5.)
- **Microsoft 365 Copilot can now be purchased without a qualifying Microsoft 365 subscription.** Since **December 1, 2026**, the Copilot license no longer requires a qualifying base plan — but the experiences each user actually gets still depend on the Microsoft 365 apps and services they are licensed for: work-data grounding, in-app Copilot, and the admin controls all presuppose the underlying Microsoft 365 seat. (Chapter 16.)
- **SharePoint Online one-time passcode (SPO OTP) is retired; Entra B2B email one-time passcode is not.** SharePoint's own external authentication, which let a guest exist only inside SharePoint with no directory account, was retired for commercial tenants during **October 2026**, after new external sharing moved to Microsoft Entra B2B between May and July 2026. Microsoft Entra B2B email one-time passcode authentication remains the fallback for guests who cannot sign in another way — but the guest now has a B2B guest account in your directory. (Chapter 7.)
- **Practice Assessments: none for MS-102, none yet for AB-650.** The official Practice Assessment for MS-102 was withdrawn with the exam's retirement on November 30, 2026, and as of December 2026 Microsoft had not yet published an official Practice Assessment for AB-650 (it usually appears within eight weeks of general availability). Until it appears, this book's mock exams and the adjacent exams' practice assessments are your timed-practice options; check the current Practice Assessment list on Microsoft Learn for your target exam. (Front matter, Chapter 15.)
- **MemberOf Next is still in preview.** At the December 14, 2026 check, Microsoft Learn still documented MemberOf Next as a preview feature (same rule syntax, twice-daily processing, requires Microsoft Entra ID Governance with Standard priority) — the migration path for dynamic groups and administrative units whose `memberOf` rules stopped updating on November 3, 2026. Entitlement-management policies still have no migration path: the operator must be removed from their rules. (Chapter 3.)
- **A caution on Microsoft Perception:** it was announced as generally available at Ignite 2026, but Microsoft Learn still documents it as a limited public preview. Treat the GA headlines as ahead of the documentation until Learn says otherwise.
- **Heads-up, as printed in the book:** Exam MS-102 and the Microsoft 365 Certified: Administrator Expert credential **retired on November 30, 2026**. Read the book's MS-102 preparation guidance as a record of the MS-102 syllabus; the administration skills it teaches remain current practice, and AB-650 is the relevant current pathway — not a renamed MS-102 and not a substitute for the retired Administrator Expert credential.

## Confirmed current (checked December 14, 2026)

The following facts were re-verified against Microsoft Learn and are the ones readers most often need to trust quickly. Microsoft's documentation remains the final authority.

| Fact | Confirmed | Notes |
|---|---|---|
| Exam MS-102 and the Microsoft 365 Certified: Administrator Expert credential retired on **November 30, 2026** | December 14, 2026 | Stated in the front matter and Chapter 15. The official Practice Assessment for MS-102 was withdrawn at retirement; none had yet appeared for AB-650 as of December 2026. |
| MS-102 passing score is **700 / 1000**; the appointment is 120 minutes with **100 minutes** of exam time | October 2026 | Microsoft does not publish an exact question count. |
| The MS-102 domain weightings shown in the book's table come from the official study guide (tenant 25–30%, Entra identity 25–30%, Defender XDR 30–35%, Purview 10–15%); Microsoft's exam-details page displayed **different** weightings for the same April 28, 2026 update (10–15% / 25–30% / 35–40% / 15–20%) while the exam was live | December 14, 2026 | Neither official page is treated as erroneous; the discrepancy is disclosed in the book. Since the exam's retirement, the exam-details page carries the retirement notice and no longer displays weightings; the study guide's set is the one that remains published. |
| **AB-650** (Administering Microsoft 365 and AI Services) is an official, generally available Microsoft exam, tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification | November 2026 | A relevant current pathway — **not** an identical replacement for MS-102 or the Administrator Expert credential. |
| Purview **Audit (Standard)** retains logs **180 days**; **Audit (Premium)** retains Exchange/SharePoint/OneDrive/Entra records **1 year** by default for E5-licensed users; reaching **10 years** requires the **10-Year Audit Log Retention add-on license** in addition to E5, assigned to the user who generated the record | October 20, 2026 | Corrected and qualified in Chapter 12 during the final revision pass. |
| `Get-MessageTrace` (legacy) was deprecated September 1, 2025; the book teaches the **V2** cmdlets. `Get-MessageTraceV2` requires the Exchange Online PowerShell V3 module **version 3.7.0 or later**, returns 1,000 results by default (maximum 5,000 via `-ResultSize`), and pages further back with `-StartingRecipientAddress` | October 20, 2026 | Chapter 6 and Appendix A. |
| The `memberOf` dynamic membership rule operator was a **preview** feature; its preview **ended on November 3, 2026**, and dynamic groups, dynamic administrative units, and entitlement-management policies still using it no longer update (Message Center MC1448379); MemberOf Next (preview, twice-daily processing, Entra ID Governance with Standard priority) is the documented migration path for dynamic groups and administrative units | November 2026 | Chapter 3. |
| **Entra Connect Sync** must be upgraded to version **2.6.84.0 or later** with application-based authentication by **April 7, 2027**, after which synchronization stops | October 2026 | Chapter 4. Check your version in Synchronization Service Manager → Help → About, or in the Entra admin center's Connect Health blade. |
| **Safe Attachments** action in the Standard and Strict preset security policies is **Block** | October 17, 2026 | Chapter 9. |
| **Defender for Office 365 Plan 1** has been included in Office 365 E3 / Microsoft 365 E3 since **July 1, 2026** | October 19, 2026 | Chapter 9. |

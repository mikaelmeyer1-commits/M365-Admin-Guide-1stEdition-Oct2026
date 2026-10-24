# Errata & Confirmed-Current Notes

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (October 2026), by Mikaël Meyer, MSc.

This page tracks two things:

1. **Errata** — anything in the printed or digital book that turns out to be wrong, unclear, or overtaken by a Microsoft change.
2. **Confirmed-current notes** — facts that readers ask about most, re-verified against Microsoft Learn, so you can trust them without redoing the audit yourself.

## How versioning works

Every entry is scoped to the edition it affects. When you report or check an item, name your format:

- **Kindle** — First Edition (ebook)
- **Paperback** — First Edition, 696 pages
- **Hardcover** — First Edition, 504 pages

Entries are dated and are never silently edited: if a later check changes a conclusion, a new dated entry supersedes the old one and says so.

## Errata

**No errata reported yet.** The First Edition was audited twice against Microsoft Learn before publication (see `CHANGELOG.md` for what that audit verified and corrected). If you find an error, please open an issue in this repository with the format, the chapter, and the page or section — corrections will be recorded here and fixed in any future printing.

### Entry template (for future errata)

| Date | Format(s) affected | Location | Issue | Correction / status |
|---|---|---|---|---|
| — | — | — | — | — |

## Confirmed current as of October 2026

The following facts were re-verified during the book's pre-publication audit and are the ones readers most often need to trust quickly. Microsoft's documentation remains the final authority — Microsoft 365 changes weekly.

| Fact | Confirmed | Notes |
|---|---|---|
| Exam MS-102 and the Microsoft 365 Certified: Administrator Expert credential retire on **November 30, 2026** | October 2026 | Stated in the front matter and Chapter 15. |
| MS-102 passing score is **700 / 1000**; the appointment is 120 minutes with **100 minutes** of exam time | October 2026 | Microsoft does not publish an exact question count. |
| The MS-102 domain weightings shown in the book's table come from the official study guide (tenant 25–30%, Entra identity 25–30%, Defender XDR 30–35%, Purview 10–15%); Microsoft's exam-details page displays **different** weightings for the same April 28, 2026 update (10–15% / 25–30% / 35–40% / 15–20%) | October 20, 2026 | Neither official page is treated as erroneous; the discrepancy is disclosed in the book. |
| **AB-650** (Administering Microsoft 365 and AI Services) is an official Microsoft exam **in beta**, tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate (beta) certification | October 20, 2026 | A relevant current pathway — **not** an identical replacement for MS-102 or the Administrator Expert credential. |
| Purview **Audit (Standard)** retains logs **180 days**; **Audit (Premium)** retains Exchange/SharePoint/OneDrive/Entra records **1 year** by default for E5-licensed users; reaching **10 years** requires the **10-Year Audit Log Retention add-on license** in addition to E5, assigned to the user who generated the record | October 20, 2026 | Corrected and qualified in Chapter 12 during the final revision pass. |
| `Get-MessageTrace` (legacy) was deprecated September 1, 2025; the book teaches the **V2** cmdlets. `Get-MessageTraceV2` requires the Exchange Online PowerShell V3 module **version 3.7.0 or later**, returns 1,000 results by default (maximum 5,000 via `-ResultSize`), and pages further back with `-StartingRecipientAddress` | October 20, 2026 | Chapter 6 and Appendix A. |
| The `memberOf` dynamic membership rule operator is a **preview** feature whose public preview is ending; after **November 3, 2026**, dynamic groups, dynamic administrative units, and entitlement-management policies using it stop updating (Message Center MC1448379) | October 20, 2026 | Chapter 3. |
| **Entra Connect Sync** must be upgraded to version **2.6.84.0 or later** with application-based authentication by **April 7, 2027**, after which synchronization stops | October 2026 | Chapter 4. Check your version in Synchronization Service Manager → Help → About, or in the Entra admin center's Connect Health blade. |
| **Safe Attachments** action in the Standard and Strict preset security policies is **Block** | October 17, 2026 | Chapter 9. |
| **Defender for Office 365 Plan 1** has been included in Office 365 E3 / Microsoft 365 E3 since **July 1, 2026** | October 19, 2026 | Chapter 9. |

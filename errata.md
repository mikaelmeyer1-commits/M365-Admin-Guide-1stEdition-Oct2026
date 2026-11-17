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

**First errata recorded November 16, 2026** — see the dated update section at the end of this file. The First Edition was audited in six documented passes against Microsoft Learn before publication, and a seventh pass followed on November 16, 2026 (see `CHANGELOG.md` for what those audits verified and corrected). If you find an error, please open an issue in this repository with the format, the chapter, and the page or section — corrections will be recorded here and fixed in any future printing.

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

## Updates — November 16, 2026 (seventh audit pass)

The entries below supersede the October 2026 confirmed-current notes they name. The original notes above are kept unchanged, as this file's versioning rule requires.

| Date | Format(s) affected | Location | Issue | Correction / status |
|---|---|---|---|---|
| November 16, 2026 | All formats + this companion | Front matter, Chapters 15–16, companion README / CHANGELOG / Practice Question 30 | The book describes Exam AB-650 and its certification as being in beta. Microsoft has since ended the beta period: the Learn pages for the exam and for the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification no longer carry the beta label, and the AB-650 study guide now publishes the skills outline officially (tenants and workloads 20–25%, governance and security 40–45%, AI services 35–40%; passing score 700). | Read every "(beta)" attached to AB-650 as historical. AB-650 is a live, generally available exam; it remains an Associate-level pathway in its own right, not a renamed MS-102 and not a substitute for the retiring Administrator Expert credential. Practice Question 30's answer stays B in substance, minus the word "beta" (corrected in this companion). |
| November 16, 2026 | All formats + this companion | Chapter 3, companion Practice Question 1 | The book speaks of the `memberOf` preview as ending on November 3, 2026. That date has now passed. | Since November 3, 2026, dynamic groups, dynamic administrative units, and entitlement-management auto-assignment policies built on `memberOf` no longer update: membership is frozen at its last calculated state, and auto-assignment policies sit quarantined until the operator is removed from their rules. Nothing was deleted automatically; treat the frozen membership — not an error message — as the symptom. |
| November 16, 2026 | All formats | Chapter 2 | The book describes Semi-Annual Enterprise Channel with its pre-July-2026 model (feature updates twice a year; eight months of support per version) and Microsoft 365 Backup with a fixed one-year retention period. | Semi-Annual Enterprise Channel changed in July 2026: releases are monthly, feature updates are monthly, a feature release is supported for one month with a further two months of rollback to the previous feature release (an effective three-month window). Microsoft 365 Backup's recovery window is now set on each policy — Exchange: 3 months, 6 months, 1 year, or 2 years; SharePoint and OneDrive: 3 months, 6 months, or a whole number of years from 1 to 10 — with one year as the default for existing policies and content. The Backup price (USD $0.15/GB/month), the included restores, and the 10-minute Exchange restore points are unchanged. |
| November 16, 2026 | All formats + this companion | Chapter 16, companion Chapter 16 lab, Scenario 5 | The book directs readers to "Purview → Solutions → DSPM for AI". Microsoft now presents that experience as DSPM for AI (classic), alongside a newer Data Security Posture Management experience that is receiving the new features. | Follow the book's steps in the classic experience where the portal offers it; the one-click policy names — including "DSPM for AI: Detect sensitive info added to AI sites" — are unchanged. |
| November 16, 2026 | This companion only | Companion README | The README claimed "a hands-on lab in every chapter". Chapter 15 (exam strategy) has no hands-on lab in the book — its companion file says so honestly. | Corrected in the README: a hands-on lab in every chapter except Chapter 15, which teaches the study and verification method instead. |

**Advance notice (not yet an erratum):** Exam MS-102 and the Administrator Expert credential retire on November 30, 2026, as the book states. On December 1, 2026, read the book's present-tense MS-102 preparation guidance as a record of the MS-102 syllabus; the administration skills it teaches remain current practice, and any new certification attempt should be planned around the live exams named in the final chapters.

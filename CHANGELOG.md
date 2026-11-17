# Facts Verified Against Microsoft Learn as of October 2026

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (October 2026), by Mikaël Meyer, MSc.

Before publication, this book was audited in multiple passes: checkable claims were sampled — and in the second pass, checked exhaustively — against Microsoft's current official documentation on Microsoft Learn, and errors were corrected in the text. This changelog records the facts that were verified, so readers can see what the book's statements rest on. It is a record of work performed, not a guarantee: the documentation, not this book, is the final authority.

| Fact | Where verified | Date |
|---|---|---|
| MS-102 passing score is 700 out of 1000; appointment window 120 minutes with 100 minutes of exam time | Microsoft Learn — Exam MS-102 page | October 2026 |
| MS-102 skills weights per the official study guide (April 28, 2026 update): tenant 25–30%, Entra identity and access 25–30%, Defender XDR 30–35%, Purview 10–15% | Microsoft Learn — Study guide for Exam MS-102 | October 2026 |
| Microsoft's exam-details page displays different MS-102 weightings for the same update (tenant 10–15%, Entra 25–30%, Defender XDR 35–40%, Purview 15–20%); the discrepancy is disclosed in the book | Microsoft Learn — Exam MS-102 page | October 20, 2026 |
| Exam MS-102 and the Administrator Expert credential retire November 30, 2026 | Microsoft Learn — Exam MS-102 page | October 2026 |
| AB-650 (Administering Microsoft 365 and AI Services) is a beta exam tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate (beta) certification — not an identical replacement for MS-102 | Microsoft Learn — Exam AB-650 page | October 20, 2026 |
| Purview Audit (Standard) retains logs 180 days | Microsoft Learn — Microsoft Purview Audit documentation | October 2026 |
| Audit (Premium) retains Exchange/SharePoint/OneDrive/Entra records 1 year by default for E5-licensed users (180 days otherwise); 10-year retention requires the 10-Year Audit Log Retention add-on license in addition to E5, assigned to the user who generated the record | Microsoft Learn — Microsoft Purview Audit documentation | October 20, 2026 |
| Shared mailboxes need no license under 50 GB, with sign-in blocked on the account | Microsoft Learn — Exchange Online documentation | October 2026 |
| Deleted Entra users are restorable for 30 days; a deleted user's OneDrive is retained 30 days by default, configurable up to 3,650 days | Microsoft Learn — Entra ID and SharePoint Online documentation | October 2026 |
| Anti-spam bulk email threshold is 6 in the Standard preset and 5 in the Strict preset | Microsoft Learn — Defender for Office 365 preset security policies | October 2026 |
| Preset anti-phishing thresholds: Standard = level 3, Strict = level 4 | Microsoft Learn — Defender for Office 365 preset security policies | October 2026 |
| Safe Attachments action in the Standard and Strict presets is Block | Microsoft Learn — Defender for Office 365 preset security policies | October 17, 2026 |
| Defender for Office 365 Plan 1 is included in Office 365 E3 / Microsoft 365 E3 since July 1, 2026 | Microsoft Learn — Defender for Office 365 documentation | October 19, 2026 |
| Entra Connect Sync's default synchronization cycle is 30 minutes; Seamless SSO uses the AZUREADSSOACC computer account | Microsoft Learn — Microsoft Entra Connect Sync documentation | October 2026 |
| Entra Connect Sync must run version 2.6.84.0 or later with application-based authentication by April 7, 2027, after which synchronization stops | Microsoft Learn — Microsoft Entra Connect Sync documentation | October 19, 2026 |
| Cloud Sync provisions roughly every 10–20 minutes (not ~2 minutes) | Microsoft Learn — Microsoft Entra Cloud Sync documentation | October 2026 |
| The legacy `Get-MessageTrace` cmdlets were deprecated September 1, 2025; the V2 cmdlets are the current tool | Microsoft Learn — Exchange Online PowerShell documentation | October 2026 |
| `Get-MessageTraceV2` requires the Exchange Online PowerShell V3 module version 3.7.0 or later; `-ResultSize` defaults to 1,000 (maximum 5,000) and older records are reached with `-StartingRecipientAddress` | Microsoft Learn — Exchange Online PowerShell documentation | October 20, 2026 |
| Exchange Online DNS: MX target pattern, SPF include `spf.protection.outlook.com`, and two DKIM CNAME selectors | Microsoft Learn — Exchange Online documentation | October 2026 |
| Group-based licensing does not process nested groups; licensing error states include CountViolation, MutuallyExclusiveViolation, DependencyViolation, ProhibitedInUsageLocationViolation, and UniquenessViolation | Microsoft Learn — Microsoft Entra group-based licensing documentation | October 2026 |
| The `memberOf` dynamic-rule operator is a preview feature; after November 3, 2026, dynamic groups, dynamic administrative units, and entitlement policies using it stop updating (Message Center MC1448379) | Microsoft Learn / Message Center — Microsoft Entra ID | October 20, 2026 |
| Temporary Access Pass configurable lifetime ranges from 10 minutes to 30 days (1 hour and 8 hours are defaults, not limits) | Microsoft Learn — Microsoft Entra authentication documentation | October 2026 |
| Entra password protection: smart lockout threshold 10, duration 60 seconds; custom banned-password list up to 1,000 terms | Microsoft Learn — Microsoft Entra password protection documentation | October 2026 |
| Usage reports conceal user, group, and site names by default; the controlling org setting is under Settings → Org settings → Services → Reports; report data latency is 24–72 hours | Microsoft Learn — Microsoft 365 admin center reports documentation | October 2026 |
| Adoption Score is a 600-point, People-experiences-based score (the Technology experiences component was retired in January 2026) | Microsoft Learn — Microsoft 365 Adoption Score documentation | October 2026 |
| A team can hold up to 1,000 channels in total | Microsoft Learn — Microsoft Teams limits documentation | October 2026 |
| Current Channel is the default for new Microsoft 365 Apps installations; Semi-Annual Enterprise Channel gets feature updates twice a year (January and July) with monthly security updates, and per-version support is 8 months since July 2025 | Microsoft Learn — Microsoft 365 Apps update channels documentation | October 20, 2026 |
| In Intune, a device with no assigned compliance policy is treated as **Compliant** under the tenant-wide default unless an administrator changes it; the noncompliance action is "Add device to retire list" — retirement is never automatic | Microsoft Learn — Microsoft Intune device compliance documentation | October 2026 |
| A compliance-search purge action removes at most 10 items per mailbox per run and is repeated as needed | Microsoft Learn — Microsoft Purview eDiscovery documentation | October 2026 |
| Trainable classifiers require seed content of at least 50 positive and 150 negative samples | Microsoft Learn — Microsoft Purview documentation | October 2026 |
| Microsoft 365 Backup: USD $0.15/GB/month, restores included, 10-minute Exchange restore points, one-year retention | Microsoft Learn — Microsoft 365 Backup documentation | October 19, 2026 |

**Standing caution:** Microsoft 365 changes weekly. Defaults, portal layouts, and even exam outlines above were accurate against Microsoft documentation at the time of the audit (October 2026). Before applying any procedure in production, re-verify it in Microsoft Learn and prove it in a test tenant.

## Update — November 16, 2026 (seventh audit pass)

A seventh pass re-verified the facts below against Microsoft Learn on November 16, 2026. The October rows above are kept for history; where a November finding supersedes one, it says so.

| Fact (as verified November 16, 2026) | Source | Date |
|---|---|---|
| AB-650 is **no longer a beta exam**: the exam and certification pages carry no "(beta)" label, and the official study guide publishes the outline — tenants and workloads 20–25%, governance and security 40–45%, AI services 35–40%, passing score 700. (Supersedes the October 20, 2026 AB-650 row.) | Microsoft Learn — Exam AB-650 page and AB-650 study guide | November 16, 2026 |
| The `memberOf` public preview **ended on November 3, 2026**: objects using it no longer update, membership stays at its last known state, and entitlement-management auto-assignment policies are quarantined until the operator is removed. (Supersedes the October 20, 2026 `memberOf` row's tense.) | Microsoft Learn — Microsoft Entra dynamic membership rules / entitlement management | November 16, 2026 |
| Semi-Annual Enterprise Channel changed in July 2026: monthly releases and monthly feature updates; a feature release is supported 1 month with a 2-month rollback period (effective 3-month window). (Supersedes the October 20, 2026 update-channels row.) | Microsoft Learn — Microsoft 365 Apps update channels documentation | November 16, 2026 |
| Microsoft 365 Backup recovery windows are configurable per policy — Exchange: 3 months / 6 months / 1 year / 2 years; SharePoint and OneDrive: 3 months / 6 months / 1–10 whole years — defaulting to 1 year for existing policies. Price, included restores, and 10-minute Exchange restore points unchanged. (Supersedes the "one-year retention" wording of the October 19, 2026 Backup row.) | Microsoft Learn — Microsoft 365 Backup overview | November 16, 2026 |
| The original Purview DSPM for AI experience is now labelled **DSPM for AI (classic)** in Microsoft's documentation, alongside a newer Data Security Posture Management experience; one-click policy names are unchanged. | Microsoft Learn — Microsoft Purview DSPM documentation | November 16, 2026 |
| MS-102 retirement (November 30, 2026, 11:59 PM CST), the study-guide weightings (25–30 / 25–30 / 30–35 / 10–15), and the disclosed divergence with the exam-details page were re-verified unchanged; no November 2026 skills update touched MS-102. AB-900 remains as of October 14, 2026. | Microsoft Learn — Exam MS-102 page, MS-102 and AB-900 study guides | November 16, 2026 |

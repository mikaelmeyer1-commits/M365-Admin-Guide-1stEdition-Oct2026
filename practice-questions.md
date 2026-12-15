# Practice Questions — New Set (Not in the Book)

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (December 2026), by Mikaël Meyer, BBA, MSc.

These 30 multiple-choice questions were written fresh for this companion repository. They are **not** the book's 160 review questions and **not** either mock exam. They were inspired by Microsoft Learn documentation and the MS-102 study guide objectives, and each targets a misconception that working administrators commonly bring to the exam. They are not official Microsoft questions, and no actual certification exam content is reproduced.

Attempt every question before scrolling: all answers, with explanations, are collected in the Answer Key at the end of this file.

---

## Domain 1 — Tenant and Entra Identity

**1.** A dynamic security group uses the rule `(user.memberOf -any (group.objectId -eq '…'))`. What happens to that group after November 3, 2026?

A. The group is deleted automatically
B. The rule is silently rewritten to use `memberOf` on the user object instead
C. The group is converted to assigned membership with the same members
D. The group stops updating and keeps its last known membership

**2.** You need to assign a license to a user with the Microsoft Graph PowerShell SDK. Which cmdlet and parameters do you use?

A. `Set-MsolUserLicense -AddLicenses <skuId>`
B. `Assign-MgUserLicense -UserId <id> -SkuId <skuId>`
C. `Set-MgUserLicense -UserId <id> -AddLicenses @(@{ SkuId = "<skuId>" }) -RemoveLicenses @()`
D. `New-MgUserLicenseAssignment -UserId <id> -SkuId <skuId>`

**3.** A shared mailbox holds 45 GB of mail. Sign-in on its account is blocked. What licensing does it need?

A. No license — a shared mailbox under 50 GB with sign-in blocked requires none
B. A Microsoft 365 Business Standard license for the mailbox account
C. An Exchange Online Plan 2 license, because it is over 25 GB
D. A free Exchange Online Archiving license

**4.** You assign a license to a new user and receive the error state **ProhibitedInUsageLocationViolation**. What is the most likely cause, and the fix?

A. The tenant has run out of licenses; buy more seats
B. The user's usage location is not set; set it (for example, `Update-MgUser -UserId <id> -UsageLocation "CA"`), then assign again
C. The user belongs to a nested group; flatten the group first
D. The license was assigned directly instead of through a group; direct assignment is not supported

**5.** Licenses are assigned to a security group that contains a second, nested security group. What happens to the members of the nested group?

A. They receive the license after the next sync cycle
B. They receive the license, but only service plans enabled at the parent level
C. They receive the license only if the nested group is dynamic
D. Nothing — group-based licensing does not process nested groups

**6.** What is the default synchronization cycle for Microsoft Entra Connect Sync?

A. Every 30 minutes
B. Every 10–20 minutes
C. Every 2 minutes
D. Every 3 hours

**7.** After enabling Seamless SSO, which computer account appears in Active Directory?

A. `MSOL_<instanceid>`
B. `AADSSO$`
C. `SSOService$`
D. `AZUREADSSOACC`

## Domain 2 — Exchange Online

**8.** `Get-MessageTraceV2` is not available in your session. What is the prerequisite you most likely missed?

A. You must connect with `Connect-IPPSSession` instead of `Connect-ExchangeOnline`
B. The Exchange Online PowerShell V3 module must be version 3.7.0 or later
C. Message trace requires the Microsoft Graph PowerShell SDK
D. You need the legacy `Get-MessageTrace` cmdlet enabled by your tenant admin

**9.** A `Get-MessageTraceV2` query returns the maximum page of results and you still haven't found the message you need. What do you do?

A. Raise `-ResultSize` up to 5,000, then page further back using `-StartingRecipientAddress` taken from the last returned record
B. Re-run with `-ResultSize Unlimited`
C. Switch to `Get-MessageTrace`, which has no result limit
D. Narrow the window to the last 10 days — older mail cannot be traced

**10.** DKIM signing for a custom domain will not enable in the Defender portal. You published the `selector1` CNAME record yesterday. What's missing?

A. A second MX record for the DKIM subdomain
B. The `selector2` CNAME record — DKIM uses two selectors, and both must be published
C. An SPF TXT record that includes the DKIM key
D. A DMARC record with `p=reject` — DKIM cannot be enabled before DMARC enforcement

**11.** An employee has left. You need their mailbox to keep receiving mail for the team without consuming a license. Which command is correct?

A. `Set-Mailbox -Identity leaver@contoso.com -Shared $true`
B. `Convert-Mailbox -Identity leaver@contoso.com -To Shared`
C. `Set-Mailbox -Identity leaver@contoso.com -Type Shared`
D. `New-Mailbox -Shared -Identity leaver@contoso.com`

## Domain 3 — SharePoint, OneDrive, and Teams

**12.** Tenant-level sharing is set to **New and existing guests**. The Finance site collection is set to `SharingCapability = Disabled`. A user tries to share a Finance file externally. What happens?

A. The share is blocked — a site can always be made *more* restrictive than the tenant setting
B. The share succeeds but the guest gets view-only access
C. The share succeeds — the tenant setting is the ceiling and cannot be undercut per site
D. The share succeeds after an admin approval prompt

**13.** A user is deleted today. For how long is their OneDrive retained under the default setting, and what is the maximum configurable retention?

A. 7 days by default; up to 93 days
B. 30 days by default; it cannot be changed
C. 93 days by default; up to 1 year
D. 30 days by default; up to 3,650 days

**14.** A team owner reports they "hit the 200-channel limit" and asks you to raise it. What is the actual limit?

A. 200 standard channels plus 30 private channels
B. 500 channels of any type
C. 1,000 channels per team in total
D. Channels are unlimited; only private channels are capped

**15.** You've enabled shared channels and allowed B2B direct connect outbound to a partner tenant. External users from that tenant still can't be added. Why?

A. The partner tenant must also allow **inbound** B2B direct connect from your tenant
B. Shared channels don't support external users
C. The partner users need Microsoft 365 licenses in your tenant
D. You must wait for the next Connect Sync cycle

## Domain 4 — Defender XDR and Defender for Office 365

**16.** In the Standard and Strict preset security policies, what is the Safe Attachments action?

A. Dynamic Delivery
B. Monitor
C. Block
D. Redirect to the admin mailbox

**17.** Your custom anti-phishing policy for executives "isn't working" — their mail is still being handled more strictly than your policy specifies. The executives are also covered by the Strict preset. What explains this?

A. Custom policies are ignored for users with administrative roles
B. The policy priority number is too high; renumber it to 0
C. Preset policies take precedence: Strict preset → Standard preset → evaluation policies → custom policies → built-in defaults
D. The policy needs up to 7 days to replicate, like a retention policy

**18.** In the Strict preset, at what bulk complaint level (BCL) does mail start being treated as bulk/spam?

A. 6
B. 4
C. 7
D. 5

**19.** You're closing a high-severity incident that turned out to be your own red team's scheduled exercise. Which classification do you apply?

A. True positive — with comments
B. Benign positive
C. Informational, expected activity
D. False positive — expected

**20.** A compliance search purge is removing far fewer items than the search found. Why?

A. A purge action removes at most 10 items per mailbox per run — you repeat it as needed
B. Purge only deletes items newer than 30 days
C. Purge requires Audit Premium on every target mailbox
D. Purged items are only soft-deleted once per 24 hours

## Domain 5 — Microsoft Purview

**21.** How long does Purview Audit (Standard) retain audit logs?

A. 90 days
B. 180 days
C. 1 year
D. 30 days

**22.** Legal asks for 10-year audit log retention for one executive whose mailbox generated the records. What does that require?

A. Microsoft 365 E5 alone — 10 years is an E5 default
B. Audit (Premium) retention policies set to 10 years; no additional license
C. The 10-Year Audit Log Retention add-on license, in addition to E5, assigned to the user who generated the record
D. A retention label applied to the audit log itself

**23.** You are seeding a trainable classifier. What is the minimum seed content Microsoft requires?

A. 50 positive and 150 negative samples
B. 50 positive and 50 negative samples
C. 10 positive and 10 negative samples
D. 500 positive samples; negatives are optional

**24.** You've built a new DLP policy that blocks credit card numbers externally. What is the correct way to roll it out?

A. Enable it immediately — DLP rules are retroactive and safe
B. Run it in simulation mode (test mode) with policy tips, review the matches in Activity explorer, then turn it on
C. Enable it for one mailbox only — DLP supports per-mailbox scoping first
D. Turn it on but disable incident reports until Legal approves

**25.** Finance wants a rule that keeps items for 7 years and then deletes them. Which command fragment is correct?

A. `New-RetentionComplianceRule -RetentionDuration 2555 -RetentionAction DeleteAndAllowRecovery`
B. `New-RetentionComplianceRule -RetentionDuration 2555 -RetentionComplianceAction KeepAndDelete`
C. `New-RetentionPolicy -RetentionDays 2555 -Action KeepAndDelete`
D. `Set-ComplianceTag -RetentionDuration 2555 -RetentionAction KeepAndDelete`

## Domain 6 — Intune

**26.** A device is enrolled in Intune but has **no** compliance policy assigned. What is its compliance state under the tenant-wide default?

A. Noncompliant — devices are guilty until a policy proves them compliant
B. Grace period — it has 30 days to receive a policy
C. Unknown — it is excluded from Conditional Access evaluation
D. Compliant — unless an administrator has changed the tenant-wide default

**27.** You add an action for noncompliance and choose **Add device to retire list**. What actually happens?

A. Nothing automatic — retirement is never automatic; the device is placed on a list for an administrator to act on
B. The device is factory-reset at the next check-in
C. The device is immediately unenrolled and its company data is wiped
D. The user is locked out until they call the help desk

**28.** A departing employee used their personal phone for work mail under Intune app protection. You must remove the company's data and access while leaving their personal photos and apps untouched. Which action?

A. Wipe
B. Retire
C. Delete the device record only
D. Fresh Start

## Domain 7 — Copilot and AI Services

**29.** After the Copilot rollout, a user asks Copilot about a restructuring plan and gets an accurate summary of an HR document they were never sent. What is the most likely root cause?

A. Copilot indexes content across tenants and leaked the document
B. Copilot ignores permissions for users with a Copilot license
C. The document was in the user's mailbox as an attachment, so this is expected and no action is needed
D. Copilot only surfaces content the user can already access — the HR site was overshared (for example, with "Everyone except external users" or an Anyone link), and the fix is permission remediation, with Restricted Content Discovery as immediate containment

**30.** A colleague says: "MS-102 is retiring, but AB-650 is its replacement, so I'll just book that instead — it's the same exam." Which correction is accurate?

A. They're right; AB-650 is MS-102 under a new code
B. AB-650 (Administering Microsoft 365 and AI Services) is an official, generally available exam, tied to an Associate-level certification for Microsoft 365 and AI services administration — a relevant pathway, but not an identical replacement for MS-102 or the Administrator Expert credential
C. AB-650 is a fundamentals exam for end users
D. MS-102 is not retiring; the date was postponed

---

# Answer Key

## Domain 1 — Tenant and Entra Identity

**1. D.** The `memberOf` operator was a preview feature whose public preview ended on November 3, 2026; since that date, dynamic groups, dynamic administrative units, and entitlement-management policies that use it no longer update and stay in their last known state, with auto-assignment policies quarantined until the operator is removed (Message Center MC1448379). Nothing is deleted or auto-converted — which is exactly why it's dangerous: membership silently goes stale. For dynamic groups and administrative units, MemberOf Next (preview) is now the documented migration path — same rule syntax, twice-daily processing, Entra ID Governance with Standard priority; entitlement policies still need the operator removed.

**2. C.** `Set-MgUserLicense` with `-AddLicenses` / `-RemoveLicenses` is the Graph SDK cmdlet. The MSOnline cmdlet (A) is retired, and (B) and (D) are plausible-sounding cmdlet names that do not exist — inventing cmdlet names is a classic exam trap and a real-world copy-paste hazard.

**3. A.** A shared mailbox under 50 GB needs no license, provided sign-in on the account is blocked (as it should be). Over 50 GB, or if it needs features like an archive with certain holds, licensing enters the picture — but at 45 GB with sign-in blocked, none is required.

**4. B.** Certain licenses cannot be assigned to users in locations where the service isn't offered; if the usage location is missing, assignment fails with ProhibitedInUsageLocationViolation. Set the usage location first, then assign. Nested groups (C) cause silent non-processing, not this error.

**5. D.** Group-based licensing does not process nested groups — members of a nested group do not inherit the parent group's licenses. This is one of the most common "the group has the license but the user doesn't" support cases.

**6. A.** Connect Sync's default delta cycle is every 30 minutes. Option C (every 2 minutes) is Cloud Sync's synchronization cadence — the exam deliberately pairs these two engines' numbers.

**7. D.** Seamless SSO creates the `AZUREADSSOACC` computer account in AD DS, whose Kerberos keys are used to issue the SSO tokens. Protecting and periodically rolling over that account's password is part of operating SSO securely.

## Domain 2 — Exchange Online

**8. B.** The V2 message trace cmdlets require the Exchange Online PowerShell V3 module at version 3.7.0 or later. The legacy cmdlets (D) were deprecated September 1, 2025 — the correct move is to update the module, not fall back.

**9. A.** `Get-MessageTraceV2` returns 1,000 results by default and at most 5,000 with `-ResultSize`; you page to older results with `-StartingRecipientAddress`, using the last record of the previous page. There is no `Unlimited`, and the legacy cmdlet is deprecated.

**10. B.** DKIM uses two CNAME selectors (`selector1` and `selector2`) so keys can be rotated without downtime. Publishing only one is the classic reason the "Enable" action fails validation in the Defender portal.

**11. C.** `Set-Mailbox -Type Shared` converts an existing mailbox. `-Shared` is a parameter of `New-Mailbox` for creating one — it is not a switch on `Set-Mailbox`, and there is no `Convert-Mailbox` cmdlet.

## Domain 3 — SharePoint, OneDrive, and Teams

**12. A.** Site-level sharing can always be tightened below the tenant level: the effective setting is the *more restrictive* of the two. The reverse is not true — a site cannot be more permissive than the tenant allows.

**13. D.** Deleted-user OneDrive retention defaults to 30 days and can be configured up to 3,650 days (set in the SharePoint admin center or with `Set-SPOTenant -OrphanedPersonalSitesRetentionPeriod`).

**14. C.** A team can hold up to 1,000 channels in total. The "200 standard + 30 private" figure is an outdated limit that still circulates in study material — exactly the kind of stale fact the exam punishes.

**15. A.** B2B direct connect is mutual: your outbound allow plus the partner's inbound allow. Until both sides are configured, external users can't be added to a shared channel, no matter what your side shows.

## Domain 4 — Defender XDR and Defender for Office 365

**16. C.** Safe Attachments in both preset policies uses **Block**. Dynamic Delivery is a common confusion — it is an available Safe Attachments action in custom policies, but it is not what the presets apply. (The full action list is Off, Monitor, Block, and Dynamic delivery; there is no Replace action.)

**17. C.** Precedence: Strict preset first, then Standard preset, then evaluation policies, then custom policies in priority order, then built-in defaults. When a preset covers a user, it wins over your custom policy for the features it governs — check preset coverage before debugging your own policy.

**18. D.** The Strict preset's bulk threshold is 5; the Standard preset uses 6. Lower threshold = stricter treatment of bulk senders.

**19. C.** The current classification terminology uses "Informational, expected activity" for exactly this case (the older "benign positive" wording was retired). Classification drives Defender's machine learning, so picking the right one matters beyond bookkeeping.

**20. A.** A purge action removes at most 10 items per mailbox per run. Large cleanups are done by repeating the purge until the search results are exhausted — plan your change window accordingly.

## Domain 5 — Microsoft Purview

**21. B.** Audit (Standard) retains logs for 180 days. Audit (Premium) extends Exchange/SharePoint/OneDrive/Entra records to 1 year by default for E5-licensed users — the 90-day figure (A) is the retired default that older material still quotes.

**22. C.** Ten-year retention is not an E5 default and cannot be reached with a retention policy alone: it requires the 10-Year Audit Log Retention add-on license on top of E5, assigned to the user who generated the record.

**23. A.** Trainable classifiers require at least 50 positive and 150 negative seed samples before training. Undersized or lopsided seed sets are a leading cause of classifiers that never leave the "needs more data" state.

**24. B.** Simulation/test mode with policy tips shows you real matches in Activity explorer without blocking anyone. DLP policies are notorious for false positives on day one — enabling a block rule tenant-wide without a simulation period is how administrators create Monday-morning incidents.

**25. B.** The parameter is `-RetentionComplianceAction`, and `KeepAndDelete` is the value that retains for the duration (2555 days ≈ 7 years) and then deletes. Option A's `-RetentionAction DeleteAndAllowRecovery` is the kind of near-miss parameter name that fails at runtime.

## Domain 6 — Intune

**26. D.** Under the tenant-wide default, a device with no compliance policy assigned is treated as **Compliant** — the opposite of the intuitive assumption, and a genuine security consideration: assign policies deliberately, or change the default setting consciously. (This was itself a corrected error in the book's audit.)

**27. A.** "Add device to retire list" only lists the device; retiring is an administrator action, never an automatic consequence. Confusing the action name with an automatic wipe is how devices get unexpectedly managed — or unexpectedly *not* managed.

**28. B.** **Retire** removes company data, managed apps, and management from the device while leaving personal content alone — the correct leaver action for BYOD. Wipe (A) factory-resets the device and would destroy the employee's personal data.

## Domain 7 — Copilot and AI Services

**29. D.** Copilot grounds its answers in content the signed-in user already has permission to reach; it does not break the permission model. An answer like this is an oversharing discovery: audit the site's sharing (Anyone links, "Everyone except external users"), remediate the permissions, and use Restricted Content Discovery to hide the site from Copilot while you fix it.

**30. B.** AB-650 is an official Microsoft exam — it left beta and is now generally available — tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification. It covers tenant and workload administration, governance and security, and administering AI services — a relevant current pathway, but it is not MS-102 renamed, and it does not replace the Administrator Expert credential.

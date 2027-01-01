# Facts Verified Against Microsoft Learn

*Last full check: December 29, 2026.*

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (December 2026), by Mikaël Meyer, BBA, MSc.

## 2026-12-31 — D2.15 investigation deepenings (AB-650 audit)

- Real-time detections views are Malware/Phish/Content malware only (no All email/Campaigns/URL clicks); Plan 1 Take action is submit + allow/block, Move or delete is Plan 2 requiring Search and Purge (default Data Investigator/Organization Management); selection narrows at 101–200,000, batches of 50,000 or fewer advised; Go hunt Threat Explorer only; 30-day Explorer/hunting lookback; AIR not triggered if default alert policy disabled/replaced by custom; campaign Inboxed/Clicked/Click rate/Visited definitions; Content malware view qualification; built-in Teams URL warnings all licenses to 48h post-delivery; ZAP Teams external unsupported, recipient exclusions OR logic, admin-managed no notifications; remove internal users only with named roles. Checked Microsoft Learn 2026-12-31.

Before publication, this book was audited in multiple passes against Microsoft's current official documentation on Microsoft Learn, most recently three audit rounds on December 25, 2026 (facts, commands and mocks, then editorial, companion, and publication), following a complete review, three external audits (Mistral Vibe, Meta AI, ChatGPT), and an AB-650 expansion on December 14–24, 2026; errors found were corrected in the text, and statements that could not be verified against a primary source were qualified rather than asserted. The facts below are kept current: when Microsoft changes something, the row is updated in place. This changelog records the facts that were verified, so readers can see what the book's statements rest on. It is a record of work performed, not a guarantee: the documentation, not this book, is the final authority.

## Publication — December 30, 2026

*Microsoft 365 Administration — The Complete Study Guide*, First Edition, was published on Amazon (Kindle, paperback, and hardcover) on December 30, 2026: [https://a.co/d/03ukaUcT](https://a.co/d/03ukaUcT). The errata page is in function from this date.

## Post-publication notes — December 30, 2026

Cross-checks run while producing the AB-650 spin-off study guide surfaced three clarifications and one correction to the published text, now listed in `errata.md` (SMS/voice retirement: eligible-but-not-activated Global Administrators follow February 1, 2027; Built-in protection scope versus Standard/Strict/custom policies; E5 access to data access governance activity reports; "SpaceXSI" in Chapter 16 reads SpaceXAI; and, later the same day, the Chapter 7 statement that Teams content is protected through SharePoint and Exchange — channel/chat files only when the site or OneDrive account is in a backup policy, conversations not protected or restorable by Microsoft 365 Backup). Further dated facts are recorded here rather than in errata, because the book's statements are not wrong, only overtaken, in need of a planning note, in need of deepening, or following one of two contradictory official readings:

| Fact | Where verified | Date |
|---|---|---|
| Transcription permission is both per-organizer and per-user: `-AllowTranscription` must be on for the organizer **and** for the user who starts the transcript (Chapter 8 describes the organizer's policy and permitted participants without stating both sides together) | Microsoft Learn — *Manage transcription and captions for Teams meetings* | December 30, 2026 |
| Copilot prompts and responses during meetings may be retained for compliance under Purview retention policies even when recording and transcription are off, under the **Microsoft Copilot experiences** retention location (Chapter 16 covers Copilot retention generally; the meeting-context warning is added here) | Microsoft Learn — *Manage Microsoft Copilot in Teams meetings and events*; *Learn about retention for Copilot and AI apps* | December 30, 2026 |
| Microsoft 365 Backup Exchange coverage is **user and shared mailboxes only** — room and group mailboxes cannot be added to a backup policy — and not every mailbox change creates a recoverable version (draft edits, flag changes, "Do Not Forward," and importance marks are not versioned; draft items are not backed up) | Microsoft Learn — *Microsoft 365 Backup FAQ* | December 30, 2026 |
| SSPR registered-methods enforcement date is stated inconsistently by Microsoft: the Learn page *Prepopulate contact information for self-service password reset* (updated November 5, 2026) says "Starting February 2027, SSPR will only accept explicitly registered authentication methods" — the date printed in Chapter 5 — while Message Center MC1325414, updated December 8, 2026, puts enforcement in March 2027. Earlier schedules (September, then November 2026) no longer apply. Plan against the earlier February 2027 date and confirm in your tenant's Message center | Microsoft Learn — SSPR contact-information page; Message Center MC1325414 | December 30, 2026 |
| The Purview DLP policy location for Copilot is now named **Microsoft Copilot, Copilot Chat, and Copilot Cowork** (Chapter 11 describes it as DLP for Microsoft 365 Copilot and Copilot Chat); policy updates can take up to four hours to reflect in those experiences, and administrative-unit support for the location is in preview and rolling out | Microsoft Learn — Microsoft Purview DLP for Microsoft 365 Copilot and Cowork | December 30, 2026 |
| Who may change the usage-based billing method is stated inconsistently by Microsoft: the Learn page *Set up usage-based billing* says Global and Billing administrators can add, select, and change billing methods — the reading printed in Chapter 16 ("Global or Billing administrator required to change it") — while the same page also says AI administrator and License administrator roles can edit spending policies, manage limits and alerts, **and billing methods**, though they cannot create spending policies. Creating spending policies is consistently reserved to Global/Billing; whether AI/License administrators can edit billing methods is contradicted within the page, so verify in your tenant before relying on either reading | Microsoft Learn — Set up usage-based billing | December 30, 2026 |
| Whether Deferred release is available in government clouds is stated inconsistently by Microsoft: *Plan for the retirement of Targeted release* says GCC, GCC High, and DoD get Standard release only, with Deferred and Frontier unavailable, while *Modern change management — Overview* says Standard **and Deferred** are supported in government clouds and only Frontier is unavailable. Chapter 16 states that Frontier is not available in government clouds — which both pages agree on — and does not settle Deferred; verify which release preferences your tenant actually offers | Microsoft Learn — Plan for the retirement of Targeted release; Modern change management — Overview | December 30, 2026 |
| Agent 365 prerequisite licenses are mandatory and set by customer segment (Chapter 16 says only that advanced capabilities require higher-tier licensing and to verify): enterprise — Microsoft 365 E5, or Microsoft 365 E3 (or Office 365 E3 + EMS E3) plus both Defender Suite and Purview Suite; frontline — Microsoft 365 F1/F3 plus Defender and Purview Suite FLW; SMB — Microsoft 365 Business Premium (Defender Suite and Purview Suite for SMB are additionally needed to unlock full functionality, though not formal prerequisites); education — Microsoft 365 A5 for Faculty, or A3 for Faculty plus both Defender Suite and Purview Suite for Education. In mixed-license environments only users meeting their segment prerequisite are eligible for Agent 365. Signed contracts are not impacted by the prerequisite change and remain valid until renewal (grandfathering); Microsoft 365 E7 is unaffected, as it already includes E5 and Agent 365 | Microsoft Agent 365 Licensing FAQs (August 13, 2026) | December 30, 2026 |
| The CSP promotion of up to 15% on Microsoft 365 Copilot Business was extended through **June 30, 2027** (announced December 16, 2026; it had been due to end December 31, 2026), and the nonprofit Microsoft 365 Copilot CSP promotions were likewise extended through June 30, 2027 (announced December 17, 2026). The USD 18 Copilot Business figure was published through December 31, 2026 with no channel named for that end date in the sources checked, so treat it as historical pricing and do not assert a specific direct-offer expiry or conflate it with the CSP up-to-15% offer, which did not state a USD 18 price. Confirm eligibility, base SKU, and Promo ID in Partner Center before quoting; do not assume every related bundle offer was extended on the same terms | Microsoft Partner Center announcements, December 16–17, 2026 | December 30, 2026 |
| For Microsoft Graph license assignment (`POST /users/{id}/assignLicense`, the operation behind `Set-MgUserLicense`), the least privileged permission in both delegated (work or school account) and application scenarios is **LicenseAssignment.ReadWrite.All** — prefer it over the higher-privileged `User.ReadWrite.All` and `Directory.ReadWrite.All`. In delegated scenarios the signed-in user must also hold a supported Entra role (least privileged: Directory Writers, License Administrator, or User Administrator) or a custom role with the `microsoft.directory/users/assignLicense` permission; the permission alone is not sufficient | Microsoft Learn — user: assignLicense (https://learn.microsoft.com/graph/api/user-assignlicense) | December 30, 2026 |
| Agent 365 who-must-be-licensed is stated inconsistently in Microsoft's own FAQ: its explicit must-list covers OBO users, owners/sponsors/managers of agents with their own access (non-OBO), and anyone needing premium features, while its licensing principles narrow the requirement to users who interact with, manage, or sponsor agents using premium capabilities. Chapter 16 does not print either list; plan conservatively to the must-list and get Microsoft's answer in writing before ordering | Microsoft Agent 365 Licensing FAQs | December 30, 2026 |
| Agent ID sponsor groups are restricted by type: dynamic membership (security or Microsoft 365) and assigned Microsoft 365 groups may sponsor; assigned security and role-assignable groups may not; up to 100 sponsors, at most 5 groups (Chapter 16 says only that sponsors can be users or groups) | Microsoft Learn — *Administrative relationships in Microsoft Entra Agent ID* | December 30, 2026 |
| Cowork running-task excess and consumption history: the uninterrupted completion of a task crossing a per-user limit, with excess outside the limit and absent from consumed-credit dashboards, is documented for users in a **group spending policy**, and the excess is not billed **at Microsoft's sole discretion** — not a tenant entitlement. After a mid-period group change, earlier consumption carries forward and counts when the new policy's limit is enforced, even though the Consumption tab's user view shows only current-policy usage (Chapter 16 states the behavior without these qualifiers) | Microsoft Learn — *Monitor Copilot Credit spending*; *Managing AI experiences enabled by usage-based billing* | December 30, 2026 |
| Copilot Dashboard prerequisites and Agent Dashboard threshold: the dashboard needs a Microsoft 365/Office 365 business or enterprise subscription and an active Exchange Online account (the viewer needs no Copilot license, as printed); data processing starts at 50 assigned Viva Insights licenses or 1 assigned Copilot license. Both Agent Dashboard views require at least 50 assigned Microsoft Copilot licenses plus agent activity under the dedicated guidance — one Copilot Dashboard table implies 50 Viva Insights licenses suffice for every feature, so follow the stricter page and verify in tenant. The Copilot Agent Dashboard preview view **and its export** end January 15, 2027 (date as printed in Chapter 16); export beforehand | Microsoft Learn — *Connect to the Microsoft Copilot Dashboard*; *Connect to the Agent Dashboard* | December 30, 2026 |
| Intelligent-recap summaries without a saved transcript are not anonymized: they can contain participant names, speaker labels, and attribution. Licensed attendees in the organizer's organization can view them; guests and external attendees cannot. They support Purview eDiscovery and legal hold, so the 120-day default expiry is not a deletion guarantee where a hold or retention obligation applies. Where meeting-type controls are unavailable, `-AllowIntelligentRecap $false` disables recap for both transcribed and non-transcribed meetings without turning off in-meeting Copilot (deepening of errata #6) | Microsoft Learn — *Intelligent recap in Teams meetings without saving transcripts*; *Manage intelligent recap for Teams meetings* | December 31, 2026 |
| Whether a Planner plan exists immediately when a Microsoft 365 group or team is created is stated ambiguously by Microsoft: current Learn pages say group members automatically access Planner and that a new team "ties into" Planner, while the Planner tab flow offers to create a new plan or add an existing plan shared with the group; older Microsoft Q&A answers describe an automatically created or placeholder plan. Chapters 3, 6, and 7 describe the group collaboration bundle as including a Planner plan. Read that as Planner access through the supporting group, with any associated plans following group expiration/deletion; verify actual plans for a group (for example, `Get-MgGroupPlannerPlan -GroupId <group-id>`) rather than assuming a default plan exists | Microsoft Learn — *Microsoft 365 Groups overview for administrators*; *Introduction to Microsoft Teams for admins*; Microsoft Support — *Add Planner as a tab in Microsoft Teams* | December 30, 2026 |
| Cowork credit limits are a spending safeguard, not a real-time access gate: consumption and limit enforcement are evaluated asynchronously, so a user who has reached the limit might still start one or more tasks before enforcement takes effect. Control access through spending-policy scope — remove the user from every policy selecting Cowork — rather than relying on a near-zero limit (Chapter 16 states the access model without this timing caveat) | Microsoft Learn — *Determine access controls for Copilot Cowork* | December 31, 2026 |
| Three deepenings from the AB-650 Pass 1 audits (Chapter 16 RCD, Chapters 1/14 Global Administrator count, Chapter 5 risk remediation): Microsoft's RCD page states both that discovery is limited "including recently interacted files" and that users can still discover content they own or recently interacted with — treat the own/recent exception as real and verify with a clean account, as printed. Global Administrator guidance is stated two ways by Microsoft: *Best practices for Microsoft Entra roles* recommends assigning the role to fewer than five people and, separately, two cloud-only emergency access accounts not assigned to individuals, while other guidance counts the emergency accounts inside the fewer-than-five total, as printed — state the recommendations separately to avoid a merged headcount. **Require risk remediation** is not supported for external and guest users (no session revocation), so external/guest identities need a separate Conditional Access treatment | Microsoft Learn — *Restrict discovery of SharePoint sites and content*; *Best practices for Microsoft Entra roles*; ID Protection risk-based access policies | December 31, 2026 |
| Defender deepenings from the AB-650 Chapter 7 audit (Chapter 9 omits these, without contradicting them): Defender for Office 365 licensing must be acquired for users accessing protected mailboxes, shared mailboxes benefiting from protection, all SharePoint/OneDrive/Teams users when Safe Attachments for those workloads is on, and Microsoft 365 apps/Teams users when Safe Links is on — a shared mailbox is not exempt merely for being shared. Priority account protection and custom user tags are Plan 2 (Priority account system tag max 250 users); user reported settings route reports to Microsoft, a reporting mailbox, or both, with the reporting mailbox identified as a SecOps mailbox in advanced delivery; non-Microsoft phishing simulations use the advanced delivery policy (at least one MAIL FROM/DKIM domain plus one sending IP). In attack simulations, Link to Malware compromise is opening the hosted file so simulated code runs (not credential entry), login pages apply to Credential Harvest and Link in Attachment, training due dates run 7/15/30 days after the simulation ends (30 default), and payload-author/operator/reader roles cannot create or modify simulations. Alert tuning: Hide is Defender for Endpoint only and Set as behavior is not supported for Defender for Office 365 alerts (Resolve is the available custom action); exactly three default alert policies notify TenantAdmins, the outbound trio | Microsoft Learn — Defender service description licensing terms; *Get started using Attack simulation training*; advanced delivery policy; user reported settings; priority accounts; alert tuning | December 31, 2026 |
| Defender deepenings, second Chapter 7 audit round (Chapter 9 omits these, without contradicting them; SCL/click-through corrections are errata #12): the two mailbox-intelligence switches are separate — in the default anti-phishing policy mailbox intelligence is on, impersonation-protection intelligence is off, and the action is No action (Standard Junk, Strict quarantine). Outbound spam policies are not part of Standard/Strict presets. Common-attachment matches reject with an NDR by default (quarantine is the alternative) in default/Standard/Strict; customized admin notification text is not a recipient warning. Intra-organization anti-spam action value **Default** means high-confidence phishing only in commercial Microsoft 365, but currently means **None** in U.S. Government organizations (Microsoft 365 GCC, GCC High, and DoD). Quarantine retention for anti-spam and anti-phishing verdicts is owned by `QuarantineRetentionPeriod` in the anti-spam policy (1-30 days default/custom, fixed 30 in presets). Recipients can never directly release malware, Safe Attachments malware/phishing, or high-confidence phishing, whatever the quarantine policy — request only | Microsoft Learn — *Recommended email and collaboration threat policy settings*; anti-spam/anti-malware/quarantine policy pages | December 31, 2026 |
| Defender deepening, third Chapter 7 audit round (Chapter 9 omits this, without contradicting it): new custom Safe Links policies do not start from identical defaults — a policy created in the Defender portal defaults to API-only checks without URL rewriting (`DisableUrlRewrite` on) and allows click-through, while a PowerShell-created policy defaults both settings off (rewriting on, click-through blocked). Inspect the actual values instead of assuming a fresh custom policy matches Standard. Anti-phishing quarantine retention follows the first matching anti-spam policy the recipient is defined in, as printed | Microsoft Learn — *New-SafeLinksPolicy*; *Quarantined email messages in Microsoft 365* | December 31, 2026 |
| Entra identity creation and Agent 365 registry registration are separate operations (Chapter 16 omits this, without contradicting it): creating an agent identity blueprint — or the agent identity itself — does not by itself create an Agent 365 inventory record. The agent registration is an independent record, child of the identity, that makes the agent discoverable in Agent 365 administrative experiences, so a successful blueprint-creation response is not proof the agent appears in the administrative inventory. In bulk onboarding, include an `AgentRegistration` row for every identity that must appear in Agent 365 administration; an agent user is optional and not a prerequisite for registration. An identity may therefore exist with no corresponding registry entry — reconcile identities to entries, not only entries to identities | Microsoft Learn — *Agent 365 bulk onboarding with PowerShell* (https://learn.microsoft.com/en-us/microsoft-agent-365/admin/bulk-agent-365-onboarding) | December 31, 2026 |
| Attack simulation deepenings from the AB-650 D2.16 audit (Chapter 9 omits these, without contradicting them): QR-code payloads are documented for Credential Harvest, Link to Malware, Drive-by URL, OAuth Consent Grant, and How-to Guide (Microsoft's asterisked lists differ between pages, checked December 31, 2026 — verify in tenant); payload complexity falls as attack indicators rise (more indicators = lower complexity); **Assign training for me** assigns from previous simulation and training results, not current-simulation behavior alone; payload harvesting requires eligible user-reported Inbox messages confirmed by Microsoft as phishing campaigns (admin marking alone does not harvest); a repeat offender is compromised by consecutive simulations (default threshold two); simulation duration is two days by default/minimum and 30 days maximum | Microsoft Learn — *Simulate a phishing attack with Attack simulation training*; *Payload automations for Attack simulation training* | December 31, 2026 |
| Lab-safety deepenings from the AB-650 audit (omissions, not contradictions): emergency-access accounts need phishing-resistant authentication, permanent active Global Administrator, exclusion from blocking/restricting Conditional Access, monitoring/alerting and testing at least every 90 days — retain lab-created accounts only under that design; unpublishing a sensitivity label does not strip it or its protection from already-labeled content; soft-deleted mail remains recoverable in Recoverable Items\Deletions, so verify no active copies rather than claiming permanent erasure; former-employee offboarding secures sign-in first (reset password, sign out sessions, block) before shared-mailbox conversion while licensed | Microsoft Learn — *Manage emergency access accounts*; sensitivity-label removal; *Recoverable Items folder*; *Remove a former employee* | December 31, 2026 |

| Fact | Where verified | Date |
|---|---|---|
| MS-102 passing score is 700 out of 1000; appointment window 120 minutes with 100 minutes of exam time | Microsoft Learn — Exam MS-102 page | October 2026 |
| MS-102 skills weights per the official study guide (April 28, 2026 update): tenant 25–30%, Entra identity and access 25–30%, Defender XDR 30–35%, Purview 10–15% | Microsoft Learn — Study guide for Exam MS-102 | October 2026 |
| Microsoft's exam-details page displays different MS-102 weightings for the same update (tenant 10–15%, Entra 25–30%, Defender XDR 35–40%, Purview 15–20%); the discrepancy is disclosed in the book | Microsoft Learn — Exam MS-102 page | October 20, 2026 |
| Exam MS-102 and the Administrator Expert credential retire November 30, 2026 | Microsoft Learn — Exam MS-102 page | October 2026 |
| AB-650 (Administering Microsoft 365 and AI Services) is a generally available exam tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification — not an identical replacement for MS-102; its published outline weights tenants and workloads 20–25%, governance and security 40–45%, and AI services 35–40%, with a passing score of 700 | Microsoft Learn — Exam AB-650 page and AB-650 study guide | December 14, 2026 |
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
| Cloud Sync synchronization occurs every two minutes (it is a provisioning service, not a scheduled delta engine like Connect Sync's 30-minute cycle) | Microsoft Learn — Microsoft Entra Cloud Sync documentation | December 14, 2026 |
| The current message-trace tool is `Get-MessageTraceV2`, replacing the legacy `Get-MessageTrace` (the book no longer states a deprecation date for the legacy cmdlets, which could not be verified on a primary page) | Microsoft Learn — Exchange Online PowerShell documentation | December 25, 2026 |
| `Get-MessageTraceV2` searches up to 90 days of transport data, in windows of at most 10 days per query; `-ResultSize` defaults to 1,000 (maximum 5,000) and older records are reached with `-StartingRecipientAddress` (no minimum module version is stated, for the same reason as above) | Microsoft Learn — Exchange Online PowerShell documentation | December 25, 2026 |
| Exchange Online DNS: MX target pattern, SPF include `spf.protection.outlook.com`, and two DKIM CNAME selectors; current DKIM CNAME targets follow the form `selector1-<domain>._domainkey.<InitialDomainPrefix>.<DynamicPartitionCharacter>-v1.dkim.mail.microsoft` (the older `…_domainkey.<tenant>.onmicrosoft.com` form applies only to existing and initial domains) — always copy the exact values from the Defender portal or `Get-DkimSigningConfig` | Microsoft Learn — Exchange Online documentation | December 14, 2026 |
| Group-based licensing does not process nested groups; licensing error states include CountViolation, MutuallyExclusiveViolation, DependencyViolation, ProhibitedInUsageLocationViolation, and UniquenessViolation | Microsoft Learn — Microsoft Entra group-based licensing documentation | October 2026 |
| The `memberOf` dynamic-rule operator was a preview feature; its preview ended November 3, 2026, and dynamic groups, dynamic administrative units, and entitlement policies still using it no longer update — membership stays at its last known state, and auto-assignment policies are quarantined until the operator is removed (Message Center MC1448379); MemberOf Next (preview) is the migration path for dynamic groups and administrative units — same rule syntax, twice-daily processing, requires Entra ID Governance with Standard priority | Microsoft Learn / Message Center — Microsoft Entra ID | November 2026 |
| Temporary Access Pass configurable lifetime ranges from 10 minutes to 30 days (1 hour and 8 hours are defaults, not limits) | Microsoft Learn — Microsoft Entra authentication documentation | October 2026 |
| Entra password protection: smart lockout threshold 10, duration 60 seconds; custom banned-password list up to 1,000 terms | Microsoft Learn — Microsoft Entra password protection documentation | October 2026 |
| Usage reports conceal user, group, and site names by default; the controlling org setting is under Settings → Org settings → Services → Reports; report data latency is 24–72 hours | Microsoft Learn — Microsoft 365 admin center reports documentation | October 2026 |
| Adoption Score totals five People-experiences categories at 100 points each (500), plus a 100-point AI Adoption category when Copilot is present — 600 maximum (the Technology experiences component was retired in January 2026) | Microsoft Learn — Microsoft 365 Adoption Score documentation | October 2026 |
| A team can hold up to 1,000 channels in total | Microsoft Learn — Microsoft Teams limits documentation | October 2026 |
| Current Channel is the default for new Microsoft 365 Apps installations; Semi-Annual Enterprise Channel changed in July 2026 — monthly releases and monthly feature updates, with each feature release supported for 1 month plus a 2-month rollback period (an effective 3-month window) | Microsoft Learn — Microsoft 365 Apps update channels documentation | November 2026 |
| In Intune, a device with no assigned compliance policy is treated as **Compliant** under the tenant-wide default unless an administrator changes it; the noncompliance action is "Add device to retire list" — retirement is never automatic | Microsoft Learn — Microsoft Intune device compliance documentation | October 2026 |
| A compliance-search purge action removes at most 10 items per mailbox per run and is repeated as needed | Microsoft Learn — Microsoft Purview eDiscovery documentation | October 2026 |
| Trainable classifiers require seed content of at least 50 positive and 150 negative samples | Microsoft Learn — Microsoft Purview documentation | October 2026 |
| Microsoft 365 Backup: published list price USD $0.15/GiB/month, restores included, 10-minute Exchange restore points, and a recovery window set on each policy (Exchange: 3 months, 6 months, 1 year, or 2 years; SharePoint and OneDrive: 3 months, 6 months, or 1–10 whole years; 1 year by default) | Microsoft Learn — Microsoft 365 Backup documentation | November 2026 |
| The original Purview DSPM for AI experience is now labelled DSPM for AI (classic), alongside a newer Data Security Posture Management experience; one-click policy names are unchanged | Microsoft Learn — Microsoft Purview DSPM documentation | November 2026 |
| Advanced hunting data is queryable for about 30 days by default; since November 15, 2026, eligible ISOC licences (Microsoft Defender Suite, Microsoft 365 E5, Microsoft 365 E7) include up to 90 days of retention for supported Defender data, extendable to 180 days | Microsoft Learn — Defender XDR advanced hunting / ISOC retention | November 2026 |
| Entitlement-management access packages extend to agent identities and service principals (security group memberships, OAuth API permissions, Entra roles; requested by the agent identity, its sponsor, or direct admin assignment; time-bound) | Microsoft Learn — Entra Agent ID / ID Governance | November 2026 |
| Copilot Studio agent accounts are in Frontier preview; in this preview an agent account keeps one memory shared across all the people it works with, with no user opt-out; verify the current shared-memory retention period in the FAQ before relying on a fixed day count | Microsoft Learn — Copilot Studio agent accounts FAQ | November 2026 |
| Work IQ is generally available (since June 2026); its MCP policy governance is tenant-level (on/off) in the initial release; the MCP firewall in Entra Global Secure Access is in preview and inspects remote MCP servers only | Microsoft Learn — Work IQ / Global Secure Access | November 2026 |
| Microsoft-provided SMS and voice authentication retires starting February 1, 2027 for all users except Global Administrators and external users (internal guests in scope for February 1), and on July 1, 2027 for Global Administrators and external users; a user whose only MFA method is SMS or voice is then blocked at sign-in until they register a passkey (no opt-out); the retirement also applies to SSPR, with a tenant-specific 50-day grace period after the sign-in retirement date reaches the tenant | Microsoft Learn — Microsoft Entra authentication documentation | December 14, 2026 |
| Since December 1, 2026, Microsoft 365 Copilot can be purchased without a qualifying Microsoft 365 subscription; the experiences each user gets still depend on the Microsoft 365 apps and services they are licensed for | Microsoft Learn — Microsoft 365 Copilot licensing documentation | December 14, 2026 |
| SharePoint Online one-time passcode (SPO OTP) was retired for commercial tenants during October 2026; Microsoft Entra B2B email one-time passcode authentication is not retired and remains the guest fallback, with a B2B guest account in the directory | Microsoft Learn — SharePoint Online / Microsoft Entra B2B documentation | December 14, 2026 |
| The official Practice Assessment for MS-102 was withdrawn with the exam's retirement on November 30, 2026; as of December 2026, no official Practice Assessment had yet been published for AB-650 | Microsoft Learn — Practice Assessments list | December 14, 2026 |
| MemberOf Next was still in preview at the December 14, 2026 check (same rule syntax, twice-daily processing, Entra ID Governance with Standard priority) | Microsoft Learn — Microsoft Entra ID dynamic membership documentation | December 14, 2026 |
| With password hash synchronization, password-expired and account-locked-out states are not synced to Microsoft Entra ID (use PTA or federation if they must be enforced at cloud sign-in) | Microsoft Learn — Microsoft Entra hybrid identity documentation | December 14, 2026 |
| Safe Attachments policy actions are Off, Monitor, Block, and Dynamic delivery (there is no Replace action); the redirect option is available only with Monitor, and Block unscanned attachments applies only with Block | Microsoft Learn — Defender for Office 365 Safe Attachments documentation | December 14, 2026 |
| EOP assigns a spam confidence level (SCL) from -1 (trusted) through 0–1 (not spam), 5–6 (spam), and 7–9 (high-confidence spam), and a bulk complaint level (BCL) from 0 to 9 | Microsoft Learn — Defender for Office 365 anti-spam documentation | December 14, 2026 |
| Automatic enrollment has an MDM user scope and a WIP user scope; leave the WIP user scope at None unless running a deliberate Windows Information Protection scenario — a user in both scopes gets MDM on a corporate device, but WIP wins on a BYOD device and blocks MDM enrollment | Microsoft Learn — Microsoft Intune automatic enrollment documentation | December 14, 2026 |
| The Microsoft 365 Business family is capped at 300 provisioned seats in total across the Business family of plans (a tenant limit), not 300 per plan | Microsoft Learn — Microsoft 365 Business plans documentation | December 14, 2026 |
| PIM custom extensions are in preview and require Microsoft Entra ID Governance / Entra Suite, not Entra ID P2 alone | Microsoft Learn — Microsoft Entra Privileged Identity Management documentation | December 14, 2026 |
| Microsoft Perception was announced as generally available at Ignite 2026, but Microsoft Learn still documents it as a limited public preview | Microsoft Learn — Microsoft Perception documentation | December 14, 2026 |
| Customer Lockbox is included with Microsoft 365 E5 (and equivalent A5/G5 and Purview Suite licensing), or added to other plans with an Information Protection and Compliance or Advanced Compliance add-on subscription; unapproved requests expire after 12 hours and all engineer actions are audit-logged | Microsoft Learn — Customer Lockbox requests | December 29, 2026 |
| Cross-tenant mailbox migration requires a per-user, one-time Cross-Tenant User Data Migration license (assignable on source or target, also covers OneDrive); mailboxes on any hold are blocked and only user-visible content moves | Microsoft Learn — Cross-tenant mailbox migration | December 14, 2026 |
| Microsoft Sentinel is generally available in the Microsoft Defender portal alongside Defender XDR (unified incidents and advanced hunting); the Azure portal experience is supported only until March 31, 2027 | Microsoft Learn — Microsoft Sentinel in the Microsoft Defender portal | December 14, 2026 |
| Microsoft 365 E7 (generally available May 1, 2026) bundles E5 + Microsoft 365 Copilot + Microsoft Entra Suite + Agent 365 in one per-user license, announced at launch at USD $99/user/month on an annual commitment (pricing is not stated on Microsoft Learn) | Microsoft E7 announcement and licensing pages | December 25, 2026 |
| Managed Environments: all active usage needs premium coverage (per-user license or per-app/per-flow capacity; per-app pay-as-you-go covers apps only); unlicensed users blocked from February 2027 | Microsoft Learn, managed-environment licensing | December 14, 2026 |
| Cowork access is granted and governed by usage-based-billing spending policies (Copilot → Cost Management → Configuration) | Microsoft Learn, usage-based billing | December 14, 2026 |
| AB-650 expansion: Chapter 16 now covers Copilot Search, connectors, third-party AI providers, tenant Copilot settings, agent registry operations, and AI cost/usage monitoring; AB-650-weighted mock exam added | Microsoft Learn AB-650 study guide, verified December 14, 2026 | December 14, 2026 |

**Standing caution:** Microsoft 365 changes weekly. Defaults, portal layouts, and even exam outlines above were accurate against Microsoft documentation at the time of the audit (most recently re-checked December 25, 2026). Before applying any procedure in production, re-verify it in Microsoft Learn and prove it in a test tenant.

## 2026-12-24 — External audit triage (ChatGPT, Meta AI, Mistral Vibe on v17)

- AB-650 coverage additions: Copilot in Teams meetings, SharePoint Search/SAM readiness, Entra contacts, Microsoft 365 Backup procedure, Cowork administration, authentication strengths, new Outlook.
- Mock exams: Mock 2 options reshuffled (predictable key pattern broken), Mock 1 late answers balanced, AB-650 mock Q2/Q17/Q22 differentiated from Mock 1. All 150 keys re-verified.
- Glossary expanded 46 → 101 terms (106 after the December 25 rounds, below); index curated.
- Companion mock AB-650 resynchronized with the book.

## 2026-12-25 — Audit rounds 1–3 (facts, commands/mocks, editorial/companion/publication)

Facts corrected or qualified in the book on December 25, 2026, each re-checked
against Microsoft Learn; this companion was resynchronized to the corrected
text the same day (mock AB-650, labs, practice questions, scenarios, and the
PowerShell script). Errata remains empty until publication, by design.

- **Quarantine retention:** 15 days for the default anti-spam policy and
  custom anti-spam policies (portal or PowerShell, configurable 1–30 days);
  30 days for the Standard and Strict presets; malware fixed at 30 days. (An
  earlier portal/PowerShell divergence claim was withdrawn — that divergence
  concerns the phishing action, not retention.)
- **Copilot in Teams meetings:** the `-Copilot` meeting-policy values are
  organizer defaults, not hard blocks; the organizer can change the setting
  per meeting.
- **Group-based licensing** is assigned in the Microsoft 365 admin center
  (**Billing → Licenses**); Entra portal paths were harmonized
  (**Entra ID → …**, ID Protection, ID Governance, Admin units,
  **Entra ID → Custom Branding**).
- **OneDrive for unlicensed users:** by default read-only after 60 days,
  archived at 93 days (Standard storage with pay-as-you-go billing can
  extend the active period to 93–3,650 days), on a cumulative 365-day
  clock from July 1, 2026 (EDU/GCC/DoD excepted); eDiscovery access
  until day 275.
- **eDiscovery:** the classic experiences and Export tool were retired
  August 31, 2025; Content Search lives in the single *Content search* case,
  without custodians.
- **Customer Lockbox:** included with E5 (and equivalent A5/G5 and Purview
  Suite licensing), or added to other plans with an Information Protection
  and Compliance or Advanced Compliance add-on subscription.
- **Glossary:** 106 entries. **Mocks:** answer-length cue remediated in all
  three mocks and in this repository's practice set (keys no longer
  systematically the longest option); duplicate questions replaced, including
  AB-650 Q4 (Entra contacts).
- **Commands:** Graph boolean parameters corrected to the `:$true` form;
  `New-MgContact` and the `DefenderCloudAppSecurity` module (which do not
  exist) removed; phone-number assignment modernized
  (`-TelephoneNumber` / `-NumberType`); quarantine cmdlets
  (`Get-QuarantineMessage`, `Release-QuarantineMessage`) added to Appendix A
  and to `powershell/appendix-a.ps1`.
- **Qualified, not asserted:** where a primary Microsoft page could not be
  found (for example a legacy message-trace deprecation date or a minimum
  module version), the book and this companion now say so instead of stating
  the figure as verified.

## December 27, 2026 — ChatGPT continuation audit triage (CONT-01 to CONT-13)

- DKIM first-time sequence corrected (create disabled, publish CNAMEs, then enable and verify); shared-mailbox delegate licensing stated (each delegate needs their own licensed mailbox), including AB-650 mock Q9; SMTP AUTH timeline updated (new tenants after January 2027); Cloud Sync intervals distinguished (password hash sync 2–5 minutes, provisioning 10–20 minutes).
- PowerShell: license-inventory `LicenseCount` empty-result bug fixed in the book and in `powershell/appendix-a.ps1`; Copilot SKU selection hardened (exact part number, fail unless exactly one match); execution-policy guidance qualified; module-baseline and unattended-automation safety guidance added.
- Mocks: inflated distractors rewritten in professional exam style across all three mocks (Mock 2 mainly), answer-length index kept at 28–29%, all key letters unchanged; Mock 2 Q49 `New-MgUser` completed as a runnable command.

## 2026-12-27 — Meta AI audit triage

- Cloud Sync cadence corrected to the documented 2-minute provisioning cycle (users, groups, password hashes).
- New Outlook: December 2026 update — classic Outlook supported to at least 2035, automatic March 2027 switch cancelled.
- DSPM classic / DSPM for AI classic retirement by end of January 2027 added (book chapter 16 and AB-650 mock explanation; companion mock resynchronized).
- Mock Exam 2 duplicate questions replaced; print inside margin widened to meet KDP minimum for the page count (repagination at next pack build).

## 2026-12-29 — Content audit R1 (chapters 0–17, appendices, mocks)

Facts corrected or qualified in the book on December 29, 2026, against
Microsoft Learn primary pages; this companion was resynchronized locally
the same day (mock AB-650, labs ch03/ch10/ch11/ch16, scenarios, and the
PowerShell script). Errata remains empty until publication, by design.

- **Group-based licensing:** assigned in the Microsoft 365 admin center
  (**Billing → Licenses → Assign licenses**); Groups, License, or User
  Administrator (or Global Administrator) can perform the assignment.
- **Copilot Business / PIM:** month-to-month CSP billing is available and,
  since December 1, 2026, Copilot Business can be purchased without a
  qualifying base subscription (300-user ceiling unchanged); PIM requires
  Entra ID P2 or ID Governance licensing.
- **OneDrive / RCD:** Standard storage (pay-as-you-go billing) can extend
  the unlicensed-account active period to 93–3,650 days; Restricted
  Content Discovery requires both SharePoint Advanced Management
  capabilities and Microsoft 365 Copilot licensing.
- **Defender:** quarantine and email ZAP are built-in for all cloud
  mailboxes (Plan 1 adds ZAP for Teams); outbound spam has three actions,
  defaulting to restriction until the following day (UTC); ASR Warn
  Unblock requires administrator approval by default since platform
  4.18.26060 (configurable); Threat Intelligence Insights tab, entity
  enrichments prerelease; Secure Score recalculation 24–48 hours.
- **Purview:** Communication Compliance supports Microsoft-provided
  trainable classifiers only; current label scopes are Files & other data
  assets, Emails, Meetings, Groups & sites (Meetings does not extend to
  recordings/transcripts); explorers live under Information Protection →
  Explorers (Data explorer current, Content explorer classic); DLP for
  Copilot sensitivity-label condition requires E5 licensing and excluded
  items may still appear in citations; client-side auto-labeling has no
  simulation mode. `New-LabelPolicy` examples no longer use the
  Microsoft-internal `-SharePointLocation`/`-OneDriveLocation` parameters.
- **Intune / Lockbox:** since July 2026, E3 includes Intune Plan 2, Remote
  Help, and Advanced Analytics, and E5/E7 also include Endpoint Privilege
  Management, Microsoft Cloud PKI, and Enterprise Application Management;
  macOS compliance refresh is about every 8 hours by default; Customer
  Lockbox licensing as corrected in the table above.
- **Qualified, not asserted:** DSPM classic retirement timing (announced
  end of January 2027 — verify in Message center), Copilot Business
  billing terms by channel, Teams guest/external-access and group-
  expiration label locations, incident-ID formats and PIR timing, Priva
  packaging, and MailItemsAccessed generation/retention in the tenant.

## 2026-12-29 — Content audit R2 (cold re-audit: coherence, keys, crosswalk)

- **Company branding** (AB-650 tenant objective, tested in the AB-650 mock
  Q1) is now taught in book Chapter 2 — Microsoft Entra admin center →
  Entra ID → Custom Branding, Organizational Branding Administrator role,
  qualifying license — and added to the glossary (107 entries).
- **AB-650 crosswalk** (book Chapter 16) re-checked bullet by bullet
  against the published study guide: branding, SharePoint sites and
  permissions, Teams channels/owners/members and meeting transcription,
  tenant-setting sub-bullets, agent owners/sponsors, and Agent 365
  compliance gaps are now named explicitly; network connectivity insights
  are mapped to Chapter 14 instead of being classed beyond the outline.
- **Review-question answer-length cue** remediated: the correct option was
  the longest in 74 of 160 chapter review questions (46.2%); after
  distractor/key rebalancing it is 50 of 160 (31.2%), in line with the
  mocks (45 of 146 four-option items, 30.8%). No key letter changed.
- **Glossary coherence:** Restricted Content Discovery and SharePoint
  Advanced Management now state the double SAM + Copilot-licensing
  requirement; the sensitivity-label entry names the four current scopes.
- **This repository:** README verification date corrected to
  December 29, 2026; the PowerShell script's execution-policy note now
  matches the book (inspect first, organizational permission, never work
  around a requirement). Errata remains empty until publication.

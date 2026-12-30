# Real-World Scenarios — Case Studies with Solutions

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (December 2026), by Mikaël Meyer, BBA, MSc.

Five workplace situations, written for this companion repository. Each one poses the problem the way it actually lands on an administrator's desk, then walks the resolution step by step using the products and procedures taught in the book. All scenarios are fictional; any resemblance to your tenant is the nature of the job.

**How to use them:** cover the solution, work the problem in your lab tenant or on paper, then compare. The exam's case-study items reward exactly this reasoning order: contain first, investigate second, fix the system third.

---

## Scenario 1 — The CFO's mailbox is sending invoices that don't exist

**Situation.** At 07:40 on a Tuesday, the help desk gets three calls in ten minutes: external customers are receiving "updated payment instructions" emails from your CFO's real mailbox, directing them to a new bank account. The CFO is in a meeting and insists she sent nothing. A Defender alert for a suspicious inbox rule has just fired on her account.

**Your task.** Contain the incident, determine the blast radius, and return the account to service safely — in the right order.

### Solution

1. **Contain the account first — don't wait for certainty.** Disable sign-in for the CFO's account (Entra admin center, or `Update-MgUser -UserId <upn> -AccountEnabled:$false`) and revoke her sessions/tokens so existing sign-ins die with the password. A compromised sender who keeps sending while you investigate is the worst outcome.
2. **Check ID Protection (Microsoft Entra ID Protection) and sign-in logs.** Look at the risk events on the account and the sign-in log for impossible travel, unfamiliar IPs/ASNs, and legacy protocol sign-ins. Note the first anomalous sign-in time — that starts your blast-radius window.
3. **Hunt the inbox rules.** Attackers hide with rules. In Exchange Online PowerShell, list the mailbox's inbox rules (`Get-InboxRule -Mailbox <upn>`) and look for rules that delete, forward, or mark messages as read — especially rules with blank names. Check for tenant-level forwarding too: an auto-forwarding transport rule or a remote domain change.
4. **Scope the damage with message trace.** `Get-MessageTraceV2` (the current V2 cmdlet) for everything sent from the account since the window opened. Export the recipient list — Legal and Finance will need it to warn customers. Remember the result limits: 1,000 by default, 5,000 with `-ResultSize`, paging with `-StartingRecipientAddress`.
5. **Use Defender XDR to correlate.** Open the incident in the Defender portal; the attack story should connect the alert, the account, and any devices involved. Run an antivirus scan on the CFO's device; if the device shows credential-theft indicators, isolate it and treat the incident as a device compromise, not just a mailbox one.
6. **Check the audit log.** Purview Audit shows mailbox and admin operations (including MailItemsAccessed-style activity). Remember the retention horizons while you plan: Audit (Standard) keeps 180 days; E5 users get 1 year by default on Exchange/SharePoint/OneDrive/Entra records under Audit (Premium).
7. **Remediate the account, then re-enable it.** Reset the password, require MFA re-registration (revoke existing methods), confirm no new authentication methods or app passwords were added by the attacker, delete the malicious rules, and only then unblock sign-in — with the CFO present.
8. **Fix the system, not just the account.** Verify a Conditional Access policy requires MFA for administrators and high-value users, that the account wasn't relying on an exclusion, and that a risk-based policy would block or challenge the sign-in pattern you just saw. Document everything in the incident comments and classify the incident accurately — its classification feeds Defender's automation.

**Chapters that teach this:** 5 (Conditional Access, ID Protection), 6 (message trace), 10 (Defender XDR incidents), 12 (audit).

---

## Scenario 2 — The DLP policy that cried wolf

**Situation.** Three weeks ago you enabled — tenant-wide, straight to "on" — a DLP policy that blocks external sharing of files containing credit card numbers. This morning, the compliance mailbox holds 400 incident reports, the sales team is complaining that a price-list spreadsheet is blocked from a long-standing customer, and your director wants the policy "turned off before lunch." Inspection shows the "card numbers" are sixteen-digit product SKUs in the price list, and most other matches are legitimate order forms the business has shared for years.

**Your task.** Restore the business's ability to work without abandoning the protection, and rebuild trust in the policy.

### Solution

1. **Don't kill the policy — demote it.** Switch the policy to simulation/test mode with policy tips instead of deleting it. You keep visibility (matches keep appearing in Activity explorer) while the blocking stops. Deleting loses your three weeks of match data, which is now your best tuning evidence.
2. **Analyze the false positives by type.** In Activity explorer, group the matches: (a) sixteen-digit SKUs that merely *look* like card numbers, (b) real card numbers in documents that should never have been shared, (c) real card numbers in documents with a genuine business sharing need. Each class gets a different fix.
3. **Raise the bar for a match.** Edit the rule to require **High confidence** on the Credit Card Number sensitive information type. The built-in type validates check digits (Luhn) and surrounding context; random sixteen-digit strings frequently fail at high confidence — your SKU class should shrink dramatically. If SKUs still match, add an exception for content matching your SKU pattern, or move the catalog to a labeled, excluded library.
4. **Scope locations deliberately.** Confirm the policy's locations match its intent (SharePoint and OneDrive libraries where cards can legitimately live). A rule scoped to *all* sites will always find the long tail.
5. **Handle the genuine matches properly.** For class (b), the policy was right: work with the owners to remove or encrypt those files (a sensitivity label with encryption is the durable fix). For class (c), decide policy deliberately — block with user override and business justification, or route those documents to a controlled site — and record the decision with the business owner, not in IT's name alone.
6. **Communicate before you re-enable.** Tell affected teams what will be blocked, what the policy tip will say, and how overrides work. A clear tip ("This file appears to contain payment card numbers…") converts an angry block into a self-explanatory one.
7. **Re-enable in stages.** Turn the policy on for the highest-risk locations first, watch incident volume for a week, then expand. Use the PowerShell equivalents (`Get-DlpCompliancePolicy`, `Get-DlpComplianceRule`) to document the final configuration.

**Chapters that teach this:** 11 (labels and DLP), 14 (monitoring and communication discipline).

---

## Scenario 3 — Sync is dying on a deadline nobody wrote down

**Situation.** It's March 2027. A help-desk ticket says new hires stopped appearing in Microsoft 365 "a few weeks ago." On the sync server you find Microsoft Entra Connect Sync humming along — no errors in the last run — but the version is old, and a banner in the Entra admin center mentions application-based authentication. Your predecessor's handover notes say nothing about a deadline.

**Your task.** Diagnose what's actually wrong (or about to be), and get synchronization healthy and supported.

### Solution

1. **Read the real deadline.** Microsoft requires Entra Connect Sync **version 2.6.84.0 or later with application-based authentication by April 7, 2027** — after that date, synchronization stops. A sync engine that runs "without errors" on an unsupported version is not healthy; it's a countdown.
2. **Establish your actual version — with the right tool.** Do **not** rely on `Get-ADSyncScheduler`: it shows the scheduler, not the product version. Open **Synchronization Service Manager → Help → About**, or check the Entra admin center's **Connect Health** blade, which reports the sync status and version centrally.
3. **Check Connect Health for the wider picture.** While you're there, review synchronization errors per object — a "few weeks" of quiet failure usually leaves evidence: attribute errors, quarantined objects, or a specific OU that stopped exporting.
4. **Plan the upgrade like a change, not a patch.** Download the current Connect Sync release, confirm the server meets requirements, and if this is a production forest, use a staging-mode second server so you can validate the configuration and switch over cleanly. The upgrade is also the moment the authentication model moves to application-based authentication — schedule it deliberately.
5. **Validate after the change.** Force a delta cycle (`Start-ADSyncSyncCycle -PolicyType Delta`), create a test user in an in-scope OU, and confirm it appears in the cloud; check `Get-ADSyncScheduler` to confirm the scheduler is enabled and the cycle completes. Verify a password change propagates (PHS runs off-cycle, so it should be quick).
6. **Close the operational gap that caused this.** The failure mode was organizational: an external deadline with no owner. Add a recurring calendar task to review Connect Health and the Message Center monthly, and document the sync version, the deadline register, and the upgrade owner in the handover notes you wish you'd received.

**Chapters that teach this:** 4 (hybrid identity), 14 (monitoring and Message Center discipline).

---

## Scenario 4 — Legal says "keep everything." The retention policy says "delete it."

**Situation.** Your organization keeps Exchange and SharePoint content for seven years, then deletes it, under a finance retention policy. This week, Legal opens a review involving a finance manager and asks you to "make sure nothing of hers gets deleted — indefinitely." A junior admin proposes disabling the retention policy "until Legal is done." Meanwhile, the manager — unaware — is tidying her mailbox and deleting old project mail daily.

**Your task.** Preserve what Legal needs without dismantling your retention architecture.

### Solution

1. **Reject the proposed fix.** Disabling the tenant-wide retention policy to protect one custodian trades a targeted legal obligation for an organization-wide compliance gap — and deleted-by-policy content isn't your only risk: the custodian's own deletions are happening *now*.
2. **Use the tool designed for this: an eDiscovery hold.** Create (or open) the case in the Purview portal (**Solutions → eDiscovery → Cases**). Add the manager as a **custodian**, which brings her mailbox and OneDrive in as data sources.
3. **Place a hold on the custodian.** For an active review, create the hold on her mailbox (and OneDrive if relevant). For the initial stage, an infinite hold — hold all content — is the safe choice; you can narrow it to a query-based hold (senders, keywords, date range) once Legal defines scope. Confirm the hold status shows **On**.
4. **Understand how the two systems interlock.** The hold preserves content subject to it — including items the user deletes — in the background, while the seven-year retention policy keeps operating normally for everyone, including her. Held content is preserved for the hold's duration even if it would otherwise age out; when the hold is eventually released, normal retention resumes its course, including pending deletions. Neither system needs to be switched off for the other to work.
5. **Verify the hold is real, then prove it.** Confirm the custodian's data sources and hold status in the case. If you scripted any of it (`New-CaseHoldPolicy` / `New-CaseHoldRule`), re-check the result in the portal — names and parameter combinations vary by tenant.
6. **Run the eventual search from the same case.** When Legal asks for material ("Project Falcon," 2025), build the search with a scoped KeyQL query such as `(sent>=2025-01-01 AND sent<=2025-12-31) AND "Project Falcon"`, review the estimate before exporting, and export from the case in the browser — the classic Export tool was retired with the classic eDiscovery experiences on August 31, 2025; exports now download from the unified experience.
7. **Document the boundary.** Record in the case file: who requested the hold, when it was placed, its scope, and who may authorize its release. Holds that nobody remembers are the mirror image of this scenario's problem — content kept forever "because Legal, once, in 2026."

**Chapters that teach this:** 12 (retention, eDiscovery, holds), supported by 11 (the policy-vs-label and policy-vs-hold distinctions).

---

## Scenario 5 — Copilot found the salary spreadsheet

**Situation.** Your Microsoft 365 Copilot pilot has 50 delighted users. Then one of them, demonstrating Copilot to their team, asks it to "summarize recent compensation changes" — and receives a summary built from an HR spreadsheet they have never opened. The spreadsheet lives in an HR SharePoint site shared with "Everyone except external users," plus a handful of "Anyone" links created for a benefits campaign. The pilot's steering committee meets tomorrow; one member wants Copilot licenses suspended for everyone until "this is fixed."

**Your task.** Contain the exposure, explain precisely what happened, and present a remediation plan that doesn't kill the pilot.

### Solution

1. **Start from the correct mental model.** Copilot does not break or bypass permissions: it grounds answers in content the *signed-in user* can already access. The user could have opened that spreadsheet through search at any time — Copilot made an invisible permission problem visible and quotable. Saying this clearly, first, is what saves the pilot.
2. **Contain immediately with Restricted Content Discovery.** In the SharePoint admin center's data access governance tooling, identify the sites with sensitive content shared with "Everyone except external users" or heavy "Anyone" link usage, and apply Restricted Content Discovery to the HR site. Copilot (and organization-wide search) stops surfacing it while you do the real work. Verify as a pilot user that the content no longer appears in Copilot responses.
3. **Audit the true exposure.** Use the SharePoint data access governance reports to inventory overshared sites and Anyone links tenant-wide — this is a backlog, not a single site. In Purview **Information Protection → Explorers → Data explorer**, check which sensitive information types exist in those sites, and prioritize remediation by sensitivity, not by which site embarrassed you first.
4. **Remediate permissions at the source.** For the HR site: remove the broad internal sharing, replace it with the actual HR and leadership groups, expire or revoke the campaign's Anyone links, and confirm the site's sharing capability setting matches its content. Restricted Content Discovery is a tourniquet, not a cure — remove it site by site as permissions are fixed, verifying Copilot behavior each time.
5. **Put detection in place with DSPM.** In Purview's DSPM (the DSPM for AI (classic) experience in the current portal), run the assessment, review the top overshared sites it flags, and enable the one-click DLP policy *"DSPM for AI: Detect sensitive info added to AI sites"* in audit mode. Use Activity explorer's AI interaction filtering to see what users are actually asking Copilot — you'll learn where the next exposure is forming.
6. **Tighten the pilot's guardrails.** Review agent access in Copilot settings (scope **Agents** to specific users or groups rather than everyone), export the agent inventory and confirm every agent in Entra ID's Agent ID view has a named sponsor, and make sure the pilot group knows the reporting path when Copilot surfaces something surprising — today's reporter did you a favor.
7. **Report to the committee with numbers, not adjectives.** Sites assessed, sites overshared, sites remediated, links revoked, containment in place within hours, detection now continuous. Recommend the pilot continue with remediated permissions — because the alternative (no Copilot, same permissions) leaves the underlying exposure fully intact and merely unobserved.

**Chapters that teach this:** 16 (Copilot administration, oversharing, DSPM), 7 (SharePoint sharing), 11 (sensitivity labels and DLP).

---

*End of scenarios. Found a factual problem in any file in this repository? Please open an issue in this repository.*

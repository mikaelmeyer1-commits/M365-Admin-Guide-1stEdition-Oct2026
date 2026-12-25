# Mock Exam — AB-650: Administering Microsoft 365 and AI Services

This mock exam contains **50 original, scenario-based questions** weighted to the published **Exam AB-650** skills outline: Configure and manage Microsoft 365 tenants and workloads (20–25%, Q1–11), Govern and secure Microsoft 365 tenants and workloads (40–45%, Q12–32), and Manage and secure AI services in Microsoft 365 (35–40%, Q33–50). It is a study and self-assessment tool only — none of these questions are taken from the real exam, and Microsoft does not publish an exact question count for AB-650. You have a suggested **100 minutes** to complete all 50 questions in one sitting, without reference material, to simulate exam conditions. The passing benchmark is **700 out of 1000 points** on Microsoft's scaled score — as an informal rule of thumb, aim for at least 35 of 50 questions correct (roughly 70 percent), but remember scaled scoring is not a straight percentage, and score each domain separately: a pass-level total that hides a weak AI-services domain is not readiness. As of late December 2026, Microsoft had not yet published an official Practice Assessment for AB-650 (Microsoft states that Practice Assessments are usually available within eight weeks of an exam being out of beta and generally available), so timed mocks like this one are your practice option until it appears — re-check Microsoft Learn before booking, and re-check the live study guide, because Microsoft revises outlines.

Some options deliberately show retired cmdlets or wrong parameter values as distractors — they are the exam trap, not instructions; the answer key explains each one.

---

## Questions

**1.** Contoso wants its logo, background image, and a help-desk phone number on the Microsoft Entra sign-in page users see when they sign in to Microsoft 365. Where does an administrator configure this tenant branding?

A. Microsoft 365 admin center → Settings → Org settings → Organization profile, in the custom themes section only

B. SharePoint admin center → Settings → Custom themes, applied to the tenant root site collection

C. Microsoft Entra admin center → Identity → User experiences → Company branding, by creating a branding configuration

D. Microsoft Teams admin center → Teams apps → Customize store, by uploading the company logo

**2.** After an acquisition, Contoso rebrands 1,400 staff from the legacy domain fabrikam.com to contoso.com. Every employee UPN and primary email address now uses contoso.com, yet removing fabrikam.com from the tenant still fails. Which leftover is the most likely blocker?

A. The domain was verified less than 30 days ago and is still inside its verification grace period

B. Only the Global Administrator who originally added the domain is allowed to remove it

C. Custom domains can only be removed by Microsoft Support after a service request is opened

D. A shared mailbox, distribution group, or other object still carries fabrikam.com in a proxy address, even though no employee sign-in uses it

**3.** A company wants its whole organization to stay on Standard release for Microsoft 365 service features, while a 40-person pilot group receives eligible new features early through Frontier for validation. What should the administrator configure?

A. The Office Deployment Tool, with the pilot group's devices moved to the Current Channel (Preview)

B. A Conditional Access policy that targets the pilot group and the Microsoft 365 cloud apps

C. The Message center preferences, subscribing the pilot group to early feature announcements

D. Release preferences in the organization profile: Standard release for the organization, with the pilot users enrolled in Frontier

**4.** A retail chain hires 250 seasonal frontline associates each spring and releases them each autumn. HR maintains a security group of current associates, and IT wants Microsoft 365 F3 licenses to follow group membership automatically — granted on join, removed on leave. What should you configure?

A. A dynamic membership rule that assigns licenses directly to each user object based on department

B. Group-based licensing: assign the F3 license to the security group so membership controls assignment

C. An access package in entitlement management that includes the F3 license as a resource role

D. A nightly script using the MSOnline module's license cmdlets to reconcile group membership

**5.** Finance asks how the tenant will pay for usage-billed AI experiences such as Cowork, which are not covered by the per-user Copilot seat license alone. Which statement is correct?

A. Usage requires purchasing a separate Microsoft 365 tenant dedicated to AI workloads

B. Usage is included free with every Microsoft 365 E3 license once the tenant enables Frontier

C. Usage is billed per mailbox through the Exchange Online pay-as-you-go meter in the billing portal

D. Usage is metered in Copilot Credits under usage-based billing, governed by spending policies in Copilot > Cost Management

**6.** An administrator is comparing AI licenses for three needs: (1) Graph-grounded Copilot for employees, (2) tenant-wide governance and registry for agents, and (3) building custom agents in Copilot Studio. Which mapping is correct?

A. (1) Agent 365, (2) Microsoft 365 Copilot, (3) Microsoft 365 E7 only

B. (1) Copilot Chat included with Microsoft 365, (2) Entra ID P1, (3) Power Apps Premium

C. (1) Microsoft 365 Copilot, (2) Agent 365, (3) Microsoft Copilot Studio licensing

D. All three needs are covered by a single Microsoft 365 Business Standard license

**7.** A SharePoint site collection was deleted by mistake nine days ago. The tenant uses Microsoft 365 Backup with a backup policy covering the site. Which statement about recovery is correct?

A. Backup restore points for SharePoint are weekly only, so the site can only be recovered to last Sunday

B. Microsoft 365 Backup is billed per user per month, and restores require a support ticket

C. Deleted site collections cannot be restored from Backup; only individual files can

D. SharePoint/OneDrive restore points are frequent (10-minute points for full restores within the trailing 14 days, weekly points beyond), and billing is consumption-based per GiB of protected content

**8.** Branch-office users report slow Microsoft 365 performance. The administrator wants Microsoft's own view of network connectivity quality and any active service incident before blaming the local ISP. Where should they look first?

A. The Microsoft 365 roadmap, filtered to networking features in development

B. The SharePoint admin center's site performance report for the branch's team sites

C. The Entra sign-in logs, filtered to failed sign-ins from the branch office

D. Microsoft 365 admin center → Health → Service health for incidents, and the network connectivity insights for location-level connectivity quality

**9.** A support team needs a shared mailbox, support@contoso.com, that five technicians open from their own Outlook profiles. Which statement is correct?

A. The shared mailbox needs its own Microsoft 365 license and password, shared among the five technicians

B. Each technician needs a separate mailbox, with forwarding rules copying mail to all five

C. A shared mailbox does not require its own license (within size limits) and users access it with their own credentials through delegated permissions; direct sign-in to the shared account stays blocked

D. Shared mailboxes can only be created with the retired MSOnline module in PowerShell

**10.** Legal requires that Copilot in Teams meetings must not produce AI-generated notes from meeting transcripts for meetings organized by a specific group of executives, while other employees keep the feature. What is the correct control surface?

A. Delete the executives' meeting recordings from OneDrive after every meeting

B. A Teams meeting policy assigned to the executives that turns Copilot (and intelligent recap) off for their meetings

C. A Conditional Access policy blocking the Teams cloud app for the executives

D. A retention label that deletes meeting transcripts after one day

**11.** A broadly shared SharePoint site must stay accessible to everyone for business reasons, but its content must be kept out of broad organization-wide search and Copilot discovery. Which SharePoint Advanced Management control fits?

A. Restricted Content Discovery, set per site in the SharePoint admin center

B. Deleting the site's search index entry with a robots.txt file

C. Moving the site to a different tenant with Multi-Geo licensing

D. Applying a sensitivity label to the site's home page only

**12.** A partner organization needs its staff to access a team site as guests. The administrator wants invitations controlled, guest access reviewable, and the partner's tenant specifically allowed while other external tenants remain blocked. Which combination fits?

A. Enable anonymous sharing links tenant-wide and email the links to partner staff

B. Create full member accounts for partner staff with passwords managed by Contoso

C. Publish the site to the internet and rely on obscurity of the URL

D. Use Microsoft Entra B2B guest invitations with cross-tenant access settings scoped to the partner tenant

**13.** HR wants a group whose membership automatically contains every enabled user in the Sales department, updating itself as people join or leave. Which group configuration achieves this?

A. A Microsoft 365 group with a dynamic membership rule based on the department attribute

B. A distribution list synchronized nightly from a CSV file

C. A security group with assigned membership, updated by the help desk each Monday

D. A dynamic security group is impossible; only mail-enabled groups support rules

**14.** Engineers need Exchange Administrator rights only during approved change windows, with MFA, justification, and an 8-hour maximum. What should you configure?

A. Permanent active assignment of Exchange Administrator to each engineer

B. A shared break-glass account whose password is stored in a team vault

C. Privileged Identity Management: eligible assignment with just-in-time activation, MFA, justification, and maximum duration

D. Access reviews every 90 days over the engineers' permanent assignments

**15.** Regional help-desk staff must reset passwords and manage users only for their own region's population, without tenant-wide user administration rights. Which Entra feature scopes their administration?

A. Administrative units, with the User Administrator role scoped to the region's administrative unit

B. Separate Microsoft 365 tenants per region, federated with cross-tenant access

C. Dynamic groups with a rule on the office location attribute

D. Conditional Access policies targeting the help-desk staff by location

**16.** A technician must bulk-create cloud-only users from a CSV with Microsoft Graph PowerShell, with accounts enabled. Which command pattern is correct?

A. `New-MsolUser -UserPrincipalName $row.UPN -Password $row.Password` in a loop — the MSOnline module

B. `New-AzureADUser -DisplayName $row.Name -AccountEnabled $true` in a loop — the AzureAD module

C. `New-MgUser -DisplayName $row.Name -UserPrincipalName $row.UPN -MailNickname $row.Nickname -AccountEnabled:$true -PasswordProfile $PasswordProfile` in a loop

D. `New-MgUser -DisplayName $row.Name -AccountEnabled` with no value, because Graph boolean parameters are switches

**17.** A bank pilots passkeys for its 60 treasury staff. Only company-issued FIDO2 keys with attestation may register, personal authenticators must be refused, and the pilot must not enable the method for anyone else. Where is this configured?

A. Conditional Access, by creating a policy that enables the authentication method for the treasury group

B. The legacy per-user MFA page, by checking FIDO2 for each treasury user

C. The Authentication methods policy in the Microsoft Entra admin center, scoping the passkey (FIDO2) method to the treasury group and enforcing attestation with an allow-list of approved key models (AAGUIDs)

D. The Microsoft 365 admin center's Org settings, under Security & Privacy

**18.** Users keep choosing passwords containing the company name and product names. Which control blocks these choices at password-change time, including for synchronized hybrid users when deployed correctly?

A. Defender for Office 365 anti-phishing policies with impersonation protection

B. A Conditional Access policy requiring MFA after every password change

C. The SSPR registration campaign, reminding users to choose stronger passwords

D. Microsoft Entra Password Protection with a custom banned password list

**19.** A hybrid organization wants users to reset forgotten passwords themselves in the cloud, requiring two verification methods, with the new password written back to on-premises AD. What is required?

A. SSPR enabled for all users, number of methods required to reset set to 2, and password writeback enabled in Entra Connect or Cloud Sync

B. SSPR enabled for administrators only, one method required, and password hash sync disabled

C. Temporary Access Pass issued to every user as their permanent reset method

D. Security defaults enabled, which automatically provides two-method SSPR with writeback

**20.** A user reports they cannot sign in. The administrator opens the Entra sign-in logs and finds the failed attempts with an error code and a Conditional Access result of failure. What is the best next step?

A. Reset the user's password immediately, since all sign-in failures are credential problems

B. Read the failure reason and the Conditional Access policy evaluation details in the sign-in log entry to identify which policy or condition blocked the sign-in

C. Delete and recreate the user account to clear the corrupted sign-in state

D. Disable Conditional Access tenant-wide until the user can sign in

**21.** A new Conditional Access policy will require a compliant device for all users. Before enforcing it, the team wants two weeks of data on who would have been blocked. What should they do?

A. Export the policy as JSON and review it in a spreadsheet

B. Enable the policy for all users on a Friday evening and monitor the help-desk queue

C. Assign the policy to a single test user and extrapolate the results to the tenant

D. Enable the policy in report-only mode and review sign-in logs and Conditional Access insights

**22.** After a credential-stuffing wave, a retailer wants two controls live within a week: employees at high user risk must complete secure remediation before accessing apps, and any sign-in at medium-or-higher sign-in risk must pass MFA — while 3,000 guest users from partner firms stay out of scope and the policies run in report-only mode for the first 48 hours. How is this enforced?

A. Through the legacy ID Protection risk-policy blades, which remain the enforcement surface

B. Through Privileged Identity Management activation settings for all users

C. Through two Conditional Access policies — one on user risk with a secure-remediation grant, one on sign-in risk requiring MFA — scoped to employees, guests excluded, starting in report-only mode

D. Through Defender for Office 365 alert policies that email the user a password-reset link

**23.** For administrator sign-ins, the CISO requires phishing-resistant authentication — passkeys or certificate-based authentication — and wants SMS and voice explicitly not accepted for those roles. Which Conditional Access feature enforces the method strength?

A. Authentication strengths, requiring a phishing-resistant strength for the administrator roles

B. The client apps condition, set to Exchange ActiveSync and Other clients

C. Sign-in frequency set to every time, which forces the strongest method

D. The device platform condition, limited to Windows and macOS

**24.** Executives are being impersonated in email from look-alike domains. Which Defender for Office 365 control specifically targets user and domain impersonation?

A. Safe Attachments dynamic delivery for messages with attachments

B. Outbound spam policies limiting external recipients per hour

C. Anti-phishing policies with impersonation protection for protected users and domains

D. DKIM signing with a 2048-bit selector key

**25.** A phishing URL was harmless when the email was delivered and became malicious two hours later, before a user clicked it. Which control re-evaluates the destination at click time?

A. Safe Links URL rewriting with time-of-click verification

B. Zero-hour auto purge (ZAP) removing the message after delivery

C. Mail flow rules that prepend an external-sender warning banner

D. Anti-malware policies scanning attachments at delivery

**26.** The security awareness team wants to measure how many users submit credentials on a simulated phishing page, then automatically assign training to those who do. Which Defender for Office 365 capability is designed for this?

A. Threat Explorer, filtered to phishing verdicts in the last 30 days

B. Automated investigation and response (AIR) playbooks for compromised users

C. The Submissions portal, where users report phish for analysis

D. Attack simulation training, with a credential-harvest payload and training assignment

**27.** A Purview DLP policy must prevent Copilot from using documents containing credit card numbers when generating responses, without blocking users from opening those documents themselves. Which statement is correct?

A. DLP policies cannot reach Copilot interactions; only sensitivity labels apply

B. The documents must be deleted from SharePoint before Copilot can be governed

C. Apply (or auto-apply) a sensitivity label to those documents and use a Purview DLP policy at the Microsoft Copilot, Copilot Chat, and Cowork location with the Sensitivity labels condition and the Prevent Copilot from processing content action; users keep normal access to the documents, though an excluded item may still appear in citations

D. Conditional Access must block the Copilot cloud app for all users

**28.** A sensitivity label encrypts documents and restricts them to the Legal group. What happens when a non-Legal user asks Copilot about a labeled document they cannot open?

A. Copilot summarizes it anyway, because grounding bypasses document permissions

B. The label's protection bounds Copilot as it bounds the user: content the user cannot open does not feed their Copilot answers

C. Copilot emails the document owner to request access on the user's behalf

D. The label is stripped during indexing so search and Copilot work normally

**29.** Finance records must be kept for seven years and then disposed of with a review, even if users try to delete them earlier. Which Purview capability fits?

A. Retention labels with a seven-year retention period and disposition review, published to the relevant locations

B. A DLP policy that blocks deletion of files containing financial data

C. SharePoint versioning with a minimum of 500 major versions

D. Litigation hold on every mailbox, applied manually each quarter

**30.** The compliance team wants one-click Purview policies that detect sensitive information users paste into third-party AI sites and flag risky AI usage. Where do these live?

A. Defender for Cloud Apps session policies for unmanaged devices

B. DSPM for AI in Microsoft Purview, with its one-click DLP and insider-risk policies for AI interactions

C. The Microsoft 365 admin center's Copilot > Settings > Data access tab

D. Entra Identity Protection risk detections for AI applications

**31.** Before expanding Copilot licenses, the data governance team wants a recurring assessment of the SharePoint sites Copilot uses most, flagging overshared or unlabeled sensitive content. Which DSPM for AI capability provides this?

A. Weekly data assessments against the top 100 SharePoint sites used by Copilot

B. The SharePoint admin center's storage quota report, exported weekly

C. Attack simulation training reports for credential-harvest campaigns

D. The Entra access reviews report for guest users in SharePoint groups

**32.** A contractor must purchase subscriptions and manage billing, but must not reset passwords or change service settings. Which role assignment follows least privilege?

A. Global Administrator, because purchasing requires tenant-wide rights

B. License Administrator, which can purchase products and manage invoices

C. User Administrator, scoped to an administrative unit containing the contractor

D. Billing Administrator, which covers purchases, subscriptions, and billing without password or service rights

**33.** Leadership wants Copilot licenses assigned to all 2,000 employees next week. The tenant has years of overshared SharePoint sites. What is the correct rollout sequence?

A. Assign all licenses first; Copilot's permission model makes oversharing irrelevant

B. Delete every site shared with "Everyone except external users" without review

C. Enable Restricted SharePoint Search permanently as the long-term governance model

D. Discover oversharing with data access governance reports, remediate the worst sites, pilot with a group, then expand

**34.** A tenant enabled Restricted SharePoint Search last year as a temporary Copilot guardrail. What must the administrator know about its status in December 2026?

A. It is the recommended permanent control and now supports 1,000 sites

B. It was renamed Restricted Content Discovery and existing lists migrated automatically

C. It is being retired in favor of Restricted Content Discovery: new enablement has been blocked since July 31, 2026, and Microsoft directs new discoverability decisions to Restricted Content Discovery

D. It now also governs Teams chat and email grounding by default

**35.** A regulated tenant wants Copilot work-data answers to stay inside the tenant boundary, while casual web-mode chat may still use the public web. Which control and setting achieve this?

A. Copilot > Settings > Data access, turning web search off for all modes

B. The "Allow web search in Copilot" policy in the Cloud Policy service, set to disabled in work mode and enabled in web mode and Copilot Chat

C. A Conditional Access policy blocking the Bing cloud app for licensed users

D. A DLP policy that blocks prompts containing URLs

**36.** Users ask where Microsoft 365 Copilot Search is configured, and whether it needs a separate deployment project. Which statement is correct?

A. Copilot Search requires a dedicated SharePoint search center and a 90-day indexing project

B. Copilot Search is only available to tenants on the Frontier release ring

C. Copilot Search needs no separate setup for licensed users in the Copilot app; administrators tune it with bookmarks and connectors

D. Copilot Search replaces Microsoft Search and must be enabled per site collection

**37.** Employees have been buying Copilot subscriptions themselves with corporate cards, creating unmanaged licenses. Which tenant setting stops self-service purchases?

A. The self-service trials and purchases setting for Microsoft 365 Copilot (Settings > Org settings > Services), set to Do not allow

B. A Conditional Access policy blocking the Microsoft Store cloud app

C. Removing all users' credit cards from their Microsoft accounts

D. The Teams app permission policy for the Copilot app

**38.** Legal wants a custom AI disclaimer linking to the company AI policy shown to Copilot users, and wants Copilot image generation disabled tenant-wide. Where are both controlled?

A. In each user's Copilot app settings, configured by the users themselves

B. In the Purview compliance portal, under Information protection

C. In tenant Copilot settings in the Microsoft 365 admin center (AI Administrator surface)

D. In the Entra company branding configuration, as footer text

**39.** Licensed users cannot find the Copilot app in Teams. The administrator pins it in a Teams app setup policy, but it still does not appear for some users. What is the most likely cause?

A. Pinning requires a Frontier release preference for every user

B. The Copilot app must also be allowed by app permission policies (or app-centric management); a pin alone does nothing if the app is blocked

C. Users need a separate Copilot Search license before the app can be pinned

D. Teams setup policies only apply after users reinstall the Teams client

**40.** A pilot group uses Cowork under a spending policy. The pilot ends and access must be revoked for those users without affecting their Copilot seat licenses. What does the administrator do?

A. Remove the users' Microsoft 365 Copilot licenses in the admin center

B. Block the Cowork agent in Agents > All agents for the whole tenant

C. Set the tenant's release preference back to Standard release

D. Remove the users from every spending policy that selects Cowork, since the policy is also the access control

**41.** The tenant is offered Copilot models from a third-party AI provider operating as a Microsoft subprocessor. The CISO wants the provider allowed for the Research group only. Which statement describes the control?

A. Third-party providers are all-or-nothing tenant-wide and cannot be scoped

B. Provider availability is controlled per user or group (everyone, nobody, or specific users/groups) under the AI providers settings

C. Each user enables third-party models in their own Copilot app settings

D. Third-party models require a separate tenant with its own Entra directory

**42.** A Copilot connector indexes the company's ticketing system so Copilot can answer from ticket content. A user asks about a ticket they have no permission to see at the source. What should happen?

A. Copilot answers from the ticket, because indexing copies content into the tenant

B. Copilot shows the ticket title only, as a teaser for access requests

C. The connector content is indexed with its permissions (the connector is configured to honor source permissions), so Copilot and search only surface it to people who could already see it at the source

D. The ticket is emailed to the user with a sensitivity label applied

**43.** An agent built in Copilot Studio has an Entra Agent ID. Auditors ask who is accountable for this non-human identity. Which Agent ID concept answers the question?

A. The last user who chatted with the agent, recorded in the audit log

B. The tenant's Global Administrator, who owns all agent identities by default

C. The agent's sponsor: a named human accountable for the agent identity

D. Nobody; agent identities are explicitly ownerless by design

**44.** An agent identity needs time-bound access to a security group and an OAuth API permission, with the sponsor notified before expiry so access does not silently persist. Which mechanism fits?

A. Permanent direct assignment of the group and permission to the agent identity

B. An access package for the agent identity in entitlement management, with time-bound assignment

C. A Conditional Access policy that grants the permission at sign-in time

D. Sharing the sponsor's credentials with the agent through a vault

**45.** The agent registry shows several agents with no owner after their creators left the company. Why does Agent 365 surface ownerless agents, and what is the correct response?

A. Ownerless agents are automatically deleted after 24 hours; no action is needed

B. Ownerless agents are the agent equivalent of orphaned service accounts: assign an accountable owner or block/remove the agent

C. Ownerless agents inherit the Global Administrator's permissions until claimed

D. Ownerless agents only appear in tenants without Copilot licenses

**46.** An employee shared an Agent Builder "find everyone's salaries" agent with the entire organization. Which control, set beforehand, would have prevented org-wide sharing, and where does it live?

A. Deleting the employee's Copilot license after the fact

B. A retention label on the agent's SharePoint site

C. The Teams meeting policy for the employee's department

D. The org-wide sharing control under Agents > Settings > Sharing, set to specific users/groups or No users

**47.** An agent submitted for org-wide publishing is waiting in the registry, and a different agent is actively misbehaving in production. Which registry actions match each situation?

A. Publish (approve) or reject the submission in the Requests tab; block the misbehaving agent in Agents > All agents

B. Delete both agents immediately; the registry has no review workflow

C. Email the agent creators and wait for them to unpublish voluntarily

D. Disable Copilot tenant-wide until both agents are reviewed

**48.** The network team wants to inspect and allow or block MCP traffic to remote MCP servers by server, with TLS inspection. Which control provides this, and what does it require?

A. The Cloud Policy web-search setting, requiring a Copilot license

B. The MCP firewall in Microsoft Entra Global Secure Access (preview), requiring an Entra Internet Access license and TLS inspection; it sees remote MCP servers over streamable HTTP/SSE, not local stdio servers

C. Safe Links policies in Defender for Office 365, requiring Plan 2

D. SharePoint Advanced Management, requiring a Copilot license per user

**49.** Finance wants monthly visibility into Copilot Credit consumption by group, with alerts before limits are hit. Which surface provides this?

A. The Entra sign-in logs, filtered to Copilot service principals

B. Copilot > Cost Management, with spending-policy limits, alert recipients, and consumption reporting

C. The SharePoint admin center's storage metrics page

D. Viva Insights sentiment analysis for the Finance department

**50.** Leadership asks two questions: are employees actually adopting Copilot, and is Copilot service health affecting them? Which pairing of surfaces answers both?

A. Reports > Usage > Microsoft Copilot (and the Copilot Dashboard in Viva Insights) for adoption; Health > Service health for service incidents

B. The Entra audit log for adoption; the Message center for live incidents

C. DSPM for AI activity explorer for adoption; the roadmap for service health

D. Attack simulation reports for adoption; Threat Explorer for service health

---

---

## Answer key and explanations

**1. C** — Sign-in page branding (logo, background, help-desk information) is Company branding in the Microsoft Entra admin center under Identity → User experiences. Org settings themes affect the Microsoft 365 app experience, SharePoint themes affect sites, and the Teams store customization affects the Teams app catalog — none of them brand the Entra sign-in page.

**2. D** — Rebranding employee UPNs is not enough: a custom domain cannot be removed while any object — shared mailbox, group, or service account — still references it in a UPN, email, or proxy address. Hunt down those leftovers and move them to another domain first. There is no grace period or support-ticket requirement.

**3. D** — Release preferences in the organization profile keep the organization on Standard release while enrolling selected users in Frontier for early validation. The Office Deployment Tool controls Office app update channels, not service feature rollout; Conditional Access and Message center preferences do not change feature release rings.

**4. B** — Group-based licensing attaches the license to a security group; membership controls assignment and removal, with per-user errors visible in the group's license status. Access packages govern resource access, not license assignment, and the MSOnline module is retired — a distractor, not a tool.

**5. D** — Usage-billed experiences such as Cowork consume Copilot Credits under usage-based billing, governed by spending policies (scope, services, limits, alerts, billing method) in Copilot > Cost Management. The seat license alone does not meter or cap this consumption.

**6. C** — Microsoft 365 Copilot is the per-user Graph-grounded experience; Agent 365 is the agent governance/registry control plane; Copilot Studio licensing covers building custom agents. Copilot Chat included with Microsoft 365 is web-grounded and does not reach work data through Graph.

**7. D** — Microsoft 365 Backup billing is consumption-based per GiB of protected content, and SharePoint/OneDrive restore points are frequent: 10-minute points for full restores within the trailing 14 days and weekly points beyond (granular file/folder restore is limited to the recent 14-day points). Restores are self-service from the Backup surface, not support tickets.

**8. D** — Service health is the authoritative first stop for Microsoft-side incidents, and network connectivity insights give location-level connectivity quality for Microsoft 365 traffic. The roadmap describes future features, and sign-in logs or site reports do not measure network path quality.

**9. C** — Shared mailboxes do not need their own license within size limits; technicians access them with their own credentials via delegated permissions (Full Access/Send As), and the shared account's direct sign-in remains blocked. Sharing one password among five people is exactly what delegation exists to avoid.

**10. B** — Copilot in Teams meetings is governed through the organizer's Teams meeting policy, so executives' meetings can be excluded while others keep the feature. Turning transcription off alone is no longer sufficient: intelligent recap can generate an AI summary without a saved transcript, so Copilot/recap must be off in the organizer's meeting policy. Deleting recordings after the fact is not a control, and blocking Teams entirely or deleting transcripts by retention does not match the requirement.

**11. A** — Restricted Content Discovery (SharePoint Advanced Management) is the per-site scalpel: the site stays shared and usable, but its content is blocked from organization-wide search and Copilot answers unless the user owns it or recently interacted with it; site-scoped search and open-document experiences are unaffected, and propagation takes time. It does not change the sharing model.

**12. D** — Entra B2B guest invitations plus cross-tenant access settings scoped to the partner tenant give controlled, reviewable guest access for that partner only. Anonymous links and published sites abandon identity control; member accounts make Contoso responsible for partner credentials.

**13. A** — Dynamic membership rules evaluate user attributes (such as department) and keep membership current automatically; both security groups and Microsoft 365 groups support dynamic user membership. Assigned membership and CSV synchronization are manual processes that drift.

**14. C** — Privileged Identity Management makes assignments eligible rather than permanently active: just-in-time activation with MFA, justification, optional approval, maximum duration, and full audit. Access reviews attest standing access; they do not make activation just-in-time, and shared break-glass accounts are for emergencies, not change windows.

**15. A** — Administrative units scope delegated administration: a role such as User Administrator assigned with an administrative-unit scope manages only that unit's members. Dynamic groups organize membership but do not scope admin rights; separate tenants are disproportionate.

**16. C** — Graph PowerShell creates users with New-MgUser; its Boolean parameters are switches, so -AccountEnabled takes no separate value (write -AccountEnabled or -AccountEnabled:$true; use -AccountEnabled:$false to disable). Option D is incomplete: it omits the required -UserPrincipalName, -MailNickname and -PasswordProfile. MSOnline (New-MsolUser) and AzureAD (New-AzureADUser) are retired modules shown as distractors.

**17. C** — The Authentication methods policy in the Entra admin center enables passkeys/FIDO2, scopes the method to the pilot group, and carries the key restrictions: attestation enforcement plus an AAGUID allow-list of approved models is what refuses personal authenticators. Conditional Access consumes authentication methods but does not enable, scope, or restrict them; the legacy per-user MFA page manages older settings.

**18. D** — Entra Password Protection rejects passwords containing entries from the global and custom banned lists at change/reset time, and the on-premises agent extends protection to AD DS password changes for hybrid users. MFA, SSPR reminders, and anti-phishing policies do not evaluate password choice.

**19. A** — The required combination is SSPR enabled for the users, two methods required to reset, and password writeback enabled in Entra Connect or Cloud Sync so cloud resets reach on-premises AD. Temporary Access Pass is a time-limited onboarding credential, and security defaults do not configure SSPR writeback.

**20. B** — Sign-in logs record the failure reason, error code, and per-policy Conditional Access evaluation; reading that entry identifies the blocking policy or condition before touching the account. Blind password resets, account recreation, or disabling Conditional Access tenant-wide are disproportionate and often wrong.

**21. D** — Report-only mode evaluates the policy against real sign-ins and records what would have happened in sign-in logs and Conditional Access insights, without enforcing anything — the supported way to measure impact before switching the policy On.

**22. C** — Risk is enforced through Conditional Access: user-risk and sign-in-risk conditions with grant controls such as password change with MFA or MFA challenge, in separate policies for user risk and sign-in risk — do not combine both conditions in one policy. Scoping to employees excludes the guests, and report-only mode validates impact before enforcement. The legacy ID Protection risk-policy blades were retired (October 1, 2026) and are a distractor; PIM governs privileged activation, not user risk remediation.

**23. A** — Authentication strengths let a Conditional Access policy require a phishing-resistant strength (passkeys/FIDO2, certificate-based authentication, Windows Hello for Business) for administrator roles, excluding weaker methods such as SMS and voice. Sign-in frequency and device conditions do not control method strength.

**24. C** — Anti-phishing policies provide impersonation protection for protected users and domains, including look-alike domain detection. Safe Attachments detonates attachments, outbound spam limits sending volume, and DKIM authenticates your own outbound mail.

**25. A** — Safe Links rewrites URLs and re-evaluates the destination at time of click, which is precisely what catches a page that turns malicious after delivery. ZAP removes messages post-delivery based on updated verdicts but is not a click-time control; banners and attachment scanning do not re-check URLs.

**26. D** — Attack simulation training runs simulated phishing (including credential-harvest payloads), measures user actions, and assigns training automatically. Threat Explorer and AIR investigate real threats; the Submissions portal handles user-reported messages.

**27. C** — At the Copilot DLP location, sensitive information types govern prompt text (blocking external web search or, in preview, the prompt response); excluding files and emails from Copilot processing is done with the Sensitivity labels condition, so label the card-number documents (auto-labeling can find them by SIT) and prevent Copilot from processing that label. Direct user access continues. Blocking the Copilot app or deleting content overshoots the requirement.

**28. B** — Copilot grounding respects permissions and label protection: content a user cannot open does not feed their answers, and encryption/restriction labels bound what Copilot can do with labeled content. Indexing does not strip labels, and Copilot does not request access on the user's behalf.

**29. A** — Retention labels apply a retention period with disposition review at the end, and retained content cannot be permanently deleted before the period expires. DLP governs sharing, versioning keeps copies but not a governed lifecycle, and manual litigation hold is neither label-driven nor disposition-managed.

**30. B** — Microsoft Purview Data Security Posture Management (DSPM, with the original AI experience remaining as DSPM for AI (classic)) ships one-click policies with recognizable names — DLP detecting sensitive info added to AI sites, insider-risk policies for visiting AI sites and risky AI usage — plus activity visibility into AI interactions. CCS data-access settings govern Copilot reach, not third-party AI-site data loss.

**31. A** — DSPM for AI runs weekly data assessments against the top 100 SharePoint sites used by Copilot, flagging overshared, frequently accessed, or unlabeled sensitive data — a ready-made remediation backlog before license expansion.

**32. D** — Billing Administrator covers purchases, subscription and billing management, and billing support without password-reset or service-configuration rights. License Administrator cannot purchase; Global Administrator is far broader than needed; User Administrator manages users, not billing.

**33. D** — Copilot respects permissions, so rollout risk equals current oversharing: discover with data access governance reports, remediate, pilot, then expand. Restricted SharePoint Search was a temporary guardrail and is retiring; deleting shared sites unreviewed destroys business content.

**34. C** — Restricted SharePoint Search is retiring in favor of Restricted Content Discovery: new enablement blocked since July 31, 2026. It was never renamed or auto-migrated, and its allow-list capped at 100 sites.

**35. B** — Web grounding is governed by the "Allow web search in Copilot" policy in the Cloud Policy service for Microsoft 365 (config.office.com, also surfaced through Intune) — the notable control outside Copilot > Settings — with a work-mode-off/web-mode-on middle path. Note the sovereign-cloud default: web search is off by default in GCC and DoD tenants.

**36. C** — Microsoft 365 Copilot Search needs no separate setup: licensed users find it in the Copilot app, searching across Microsoft 365 and connected data, and administrators tune it with bookmarks and connectors. It is not a per-site-collection feature or a Frontier-only preview.

**37. A** — Self-service purchases are controlled per product under Settings > Org settings > Services > Self-service trials and purchases; setting Microsoft 365 Copilot to Do not allow stops employees from buying unmanaged Copilot subscriptions (allow up to 72 hours for the policy to take effect). App permission policies govern app availability, not purchasing.

**38. C** — Tenant Copilot settings (the AI Administrator surface in the Microsoft 365 admin center) hold the custom AI disclaimer (with a link to the company AI policy) and the image generation control. Company branding covers sign-in pages, and Purview information protection governs labels, not Copilot experience toggles.

**39. B** — Pinning and allowing are separate controls: the Copilot app must be allowed by app permission policies (or app-centric management) or the setup-policy pin does nothing. For licensed users the app pins by default; the policy controls where it appears.

**40. D** — A spending policy is an access control, not just a budget: a user can use Cowork only if a spending policy selecting Cowork covers them, so removing users from every such policy revokes access while seat licenses stay intact, including any All users/default policy: if such a policy selects Cowork, remove Cowork from that policy or narrow its scope — a low credit limit does not block access. Blocking the agent tenant-wide overshoots a pilot-scoped change.

**41. B** — Third-party AI providers operating as Microsoft subprocessors are controlled per population — everyone, nobody, or specific users/groups — so Research-only enablement is a supported scoping. Users do not self-enable providers, and no separate tenant is required.

**42. C** — Copilot connectors index external content with its permissions (and federated connectors fetch in real time under the user's identity), so Copilot and search only surface content the user could already see at the source, when the connector is configured for source-permission trimming (the default); an Everyone setting would deliberately widen visibility. Indexing into the tenant does not launder permissions.

**43. C** — Every Entra Agent ID identity has a sponsor, a named human accountable for the agent — the same standard applied to service principals. Agent identities are governed, not ownerless by design, and accountability does not default to the Global Administrator.

**44. B** — Access packages in entitlement management can bundle group memberships, OAuth API permissions, and Entra roles for agent identities, with time-bound assignments and sponsor notification before expiry. Permanent direct assignment is exactly the silent persistence the requirement forbids.

**45. B** — Ownerless agents are the agent equivalent of orphaned service accounts; Agent 365 surfaces them for ownership tracking so an administrator assigns an accountable owner or blocks/removes the agent. They are not auto-deleted and do not inherit administrator permissions.

**46. D** — Agents > Settings > Sharing controls who can share Agent Builder agents with the entire organization (All users by default; Specific users or groups, or No users, when tightened). It applies to new sharing actions only and does not revoke existing access or block direct sharing with named people.

**47. A** — The registry workflow is approve/reject for org-wide publishing submissions in the Requests tab, and block as the incident-response action for a misbehaving agent in Agents > All agents — the agent equivalent of blocking a compromised user's sign-in.

**48. B** — The MCP firewall in Microsoft Entra Global Secure Access (preview) inspects MCP traffic and allows/blocks by server, requires an Entra Internet Access license and TLS inspection, and sees remote MCP servers over streamable HTTP/SSE only — not local stdio servers.

**49. B** — Copilot > Cost Management holds spending policies with monthly and per-user limits, alert recipients, and consumption reporting for Copilot Credits — the finance visibility surface for usage-billed AI. Sign-in logs and storage metrics do not report credit consumption.

**50. A** — Adoption is measured in Reports > Usage > Microsoft Copilot and the Copilot Dashboard in Viva Insights (readiness, adoption, sentiment, impact); service incidents live in Health > Service health. The Message center announces planned change, not live incident status, and DSPM activity explorer shows AI interactions, not adoption trends.

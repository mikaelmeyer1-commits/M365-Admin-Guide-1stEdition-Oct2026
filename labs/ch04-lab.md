# Chapter 4 — Hybrid Identity: Microsoft Entra Connect Sync and Cloud Sync
## Hands-on Lab: Plan a Connect Sync deployment and enable PHS with Seamless SSO

This lab is a guided planning-and-configuration walkthrough. In a real production tenant you would perform it on a prepared Windows Server; in a test tenant you can complete every step up to the point of joining a lab AD DS forest. Where a full on-premises forest is unavailable, complete the steps marked *(design)* on paper — the exam rewards the design knowledge.

### Part 1: Design decisions *(design)*

- [ ] Inventory: one AD forest, `corp.contoso.com`, 1,200 users in three OUs (Staff, Faculty, ServiceAccounts). Decide scope: synchronize Staff and Faculty only; ServiceAccounts stays on-premises
- [ ] Choose the sign-in method and justify it in two sentences: **PHS** (cloud resilience plus leaked-credential detection), with **Seamless SSO** for domain-joined desktops
- [ ] Run **IdFix** against the forest and remediate all duplicates before proceeding
- [ ] Confirm UPNs match users' email addresses; plan a UPN suffix change in AD if they do not

### Part 2: Install and configure Connect Sync

- [ ] Prepare a Windows Server member server (not a domain controller) joined to `corp.contoso.com`
- [ ] Download **Microsoft Entra Connect Sync** from the Entra admin center (**Identity → Hybrid management → Microsoft Entra Connect**) and start the wizard
- [ ] Choose **Customize** setup; select **Password hash synchronization** and check **Enable single sign-on** (Seamless SSO)
- [ ] Connect to Microsoft Entra ID with a Hybrid Identity Administrator account, then connect the AD forest
- [ ] On the **Domain and OU filtering** page, select only the Staff and Faculty OUs
- [ ] Keep the default source anchor (`ms-DS-ConsistencyGuid`) and finish the wizard, letting the first synchronization run
- [ ] Verify in the Entra admin center that test users from the in-scope OUs appear with **On-premises sync enabled = Yes**, and that no ServiceAccounts objects synchronized

### Part 3: Operate the engine

- [ ] On the sync server, run `Get-ADSyncScheduler` and `Start-ADSyncSyncCycle -PolicyType Delta`
- [ ] Create a new user in an in-scope OU, force a delta cycle, and confirm the user appears in the cloud within minutes
- [ ] Change that user's password in AD DS and confirm the new password works for a cloud sign-in shortly after — evidence that password sync runs off-cycle
- [ ] Move the test user into the ServiceAccounts OU, run a delta cycle, and observe the cloud object being soft-deleted; restore it from **Deleted users** and note what happens to its "on-premises sync" status

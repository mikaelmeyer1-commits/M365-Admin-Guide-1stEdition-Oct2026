# Chapter 16 — Microsoft 365 Copilot and AI Services Administration
## Hands-on Lab: Copilot readiness, oversharing, agents, and DSPM

**Prerequisites:** A trial tenant with at least one Microsoft 365 Copilot license (a 30-day trial SKU is enough for every step below). Nothing here touches production data.

### Part 1 — License, prerequisites, and Control System tour

- [ ] In the Microsoft 365 admin center, assign the Copilot license to your test user (**Users → Active users → Licenses and apps**); confirm the user's base plan (E3/E5 or equivalent) is present for the full experience — since December 1, 2026, Copilot can be purchased without a qualifying subscription, but work-data grounding and in-app Copilot presuppose the Microsoft 365 seat
- [ ] Verify prerequisites for the test user: Entra ID account, primary mailbox in Exchange Online (`Get-EXOMailbox -Identity <upn> | Select-Object RecipientTypeDetails`), current Microsoft 365 Apps
- [ ] Open **Copilot → Settings** and walk all four tabs; record the current state of: Pin Copilot Chat, agent access (All/No/Specific), and web search grounding
- [ ] In the Teams admin center, open **Teams apps → Setup policies** and confirm whether the Copilot app is pinned and allowed for your test user

### Part 2 — Oversharing discovery and remediation

- [ ] In the SharePoint admin center, open the data access governance reports; identify the site with the most "Anyone" links, and any site containing sensitive data shared with "Everyone except external users"
- [ ] Pick one overshared test site. Before you start, confirm the prerequisites: an eligible base subscription, at least one assigned Microsoft 365 Copilot license, and SharePoint Advanced Management capabilities available to the organization. Apply **Restricted Content Discovery** (site → **Settings** → **Restrict content from Microsoft Copilot**). Then verify with a test account that has **no previous access to, ownership of, or recent interaction with** the site's content: organization-wide search and a Copilot prompt should no longer surface it — allowing for index propagation, which is not immediate and can take days on large sites, so a result that still appears right after enabling RCD does not prove the setting failed. Separately, confirm that a user who already has permission can still open the content directly by URL: RCD limits discovery, it does not change permissions or remove content from the search index, and it is a temporary control while you correct the sharing itself. Remove the restriction and confirm the behavior reverts, again allowing for propagation
- [ ] In the Purview portal, open **Information Protection → Explorers → Data explorer** and check which sensitive information types exist in your test sites; write down the two sites you would remediate first and why

### Part 3 — Agent governance

- [ ] In **Copilot → Settings → Data access → Agents**, change agent access to **Specific users or groups** and scope it to your test group; confirm a user outside the group cannot see agents
- [ ] Open **Microsoft 365 admin center → Agents → All agents**; export the inventory to Excel; select any agent and walk through the **Block** action (then unblock it)
- [ ] In **Entra ID → Agent ID → All agent identities**, confirm every agent identity shows a sponsor. If your test tenant has the agent-governance licensing (Microsoft 365 E7, or Agent 365 with Entra ID P1/E3), do this for real: create an access package for the test agent identity, assign it with a time bound, verify the agent can act only within that scope, then revoke the assignment and confirm access ends. If you do not have that licensing, draft (on paper) a Conditional Access policy that blocks high-risk agent sign-ins — assignments, conditions, grant — and note which step you could not verify live

### Part 4 — DSPM and adoption

- [ ] Open **Purview → Solutions → DSPM for AI** (labeled **DSPM for AI (classic)** in the current portal); run or review the latest weekly assessment: which of the top assessed sites are overshared?
- [ ] Enable the one-click DLP policy *"DSPM for AI: Detect sensitive info added to AI sites"* in audit mode; in **Activity explorer**, filter to AI interactions and inspect one prompt/response pair
- [ ] Open **Reports → Usage → Microsoft Copilot** and export active-user counts to CSV

### Part 5 — AB-650 combined scenario: governed AI rollout

- [ ] **Readiness:** apply Restricted Content Discovery to one overshared test site (prerequisites as in Part 2); confirm — using a test account with no previous interaction with the site, and allowing for propagation — that Copilot and Copilot Search no longer surface its content. RCD limits discovery; it does not change permissions
- [ ] **Tenant settings:** in **Copilot → Settings**, set self-service purchases to *Allow trials only*, turn on the AI disclaimer (Bold, with a policy URL), and note where release preferences live; verify the disclaimer in Word and its absence in SharePoint
- [ ] **Connector or provider:** open **Copilot → Connectors → Gallery** (or the third-party AI providers list) and scope one item to your test group only; document who can reach it and what data it can touch; confirm an out-of-scope test user cannot reach it
- [ ] **Agent governance:** review one pending registry request end to end (publish or reject with a written reason); block and unblock a test agent and confirm the user-visible effect
- [ ] **Cost gate:** create a Cowork spending policy scoped to the test group with monthly and per-user limits and yourself as alert recipient; remove the test user and confirm Cowork access is revoked
- [ ] **Measure:** export the Copilot usage report, check Cost Management consumption, read Service health for AI services; write three lines — adoption, spend, health

### Clean up

- [ ] Return agent access to its original scope, remove Restricted Content Discovery from the test site, delete the Part 5 spending policy, restore tenant settings you changed, and disable the DSPM one-click policy (or leave it in audit mode as a standing monitor — note your choice and why)

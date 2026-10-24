# Chapter 14 — Monitoring, Reporting, and Supporting the Tenant
## Hands-on Lab: Service health alerts, reports privacy, and a structured support request

**Goal:** Configure proactive service health alerting, deliberately change the reports privacy setting with documented approval, and open a properly structured test support request.

**Prerequisites:** A test tenant, a Global Administrator or Service Support Administrator account, an operations mailbox you control, and written approval (even a one-line email from your lab partner acting as "data protection approver") for Part 2.

### Part 1 — Service health email alerts

- [ ] Sign in to the Microsoft 365 admin center and open **Health → Service health**
- [ ] Select **Customize → Email**, then enable email notifications for issues in your services
- [ ] Add your operations mailbox address (in a production tenant this would be a distribution list; in the lab, use your test alert mailbox)
- [ ] Choose to be notified for **incidents and advisories** for at least Exchange Online and Microsoft Teams, then **Save**
- [ ] Confirm the setting persisted by leaving and re-opening the Preferences pane

### Part 2 — Show user names in usage reports (with approval)

- [ ] Open your lab approval note and confirm it authorizes identifiable report data for the exercise; state the rationale in your own words: *per-user reporting is needed to find inactive accounts for license reclamation, and role access to reports is limited to named administrators*
- [ ] Before changing anything, open **Reports → Usage → Exchange → Email activity** and observe that per-user rows show concealed identifiers
- [ ] Go to **Settings → Org settings → Services → Reports** and clear the concealment option (**Display concealed user, group, and site names in all reports**), then **Save**
- [ ] Re-open the email activity report and verify real user principal names now appear; note in your lab journal that readers of reports (Reports Reader and above) can now see identifiable activity
- [ ] *(Optional but instructive)* Turn concealment back on and observe the report revert — proving this is an org setting, not a per-report choice

### Part 3 — File a test support request

- [ ] In your test tenant, select **Support → Help & support** and search for a harmless test topic such as "shared mailbox not receiving external mail"
- [ ] Review the suggested articles, then continue to **Contact Support**
- [ ] Complete the form as if this were real but prefixed for clarity: title `[TEST] Shared mailbox external mail diagnostic`, describe a fictional single-user impact, and select **Severity C** — the correct choice for a non-urgent question
- [ ] Submit, record the SR number in your lab journal, and locate the case under **Support → View service requests**
- [ ] Add a comment to the case ("Test case for training; may be closed") and, if the tenant is shared, close or note the case per your lab rules rather than leaving Microsoft engineers chasing a training ticket

### Verification

- [ ] The Service health email preference shows your mailbox saved
- [ ] The Org settings Reports page reflects your final chosen concealment state, and the usage report matches it
- [ ] A service request with an SR number exists in the tenant's request list with your severity selection recorded

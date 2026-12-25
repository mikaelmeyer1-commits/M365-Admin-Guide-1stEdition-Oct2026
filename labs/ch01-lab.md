# Chapter 1 — Microsoft 365 Foundations: Architecture, Plans, and the Administrator's Toolkit
## Hands-on Lab: Explore the admin centers and delegate a role

**Scenario:** You are the new Microsoft 365 administrator for a small training tenant. Your manager asks you to familiarize yourself with the admin portals and to delegate help-desk duties to a colleague without giving them Global Administrator.

**Prerequisites:** A Microsoft 365 trial or developer tenant, a Global Administrator account, and one standard test user account (for example, `alex@contoso.onmicrosoft.com`).

- [ ] Sign in to **admin.microsoft.com** and switch between the simplified view and the dashboard view; note which tasks appear only in the dashboard view
- [ ] From the admin center's **Admin centers** navigation, open the **Microsoft Entra**, **Exchange**, and **Teams** admin centers in turn, and map each one's top-level navigation to the workloads in this chapter
- [ ] In the Entra admin center, open **Entra ID → Users**, locate the test user, and note the user's UPN and account status
- [ ] Back in the Microsoft 365 admin center, assign the **Helpdesk Administrator** role to the test user using the chapter's portal procedure
- [ ] Sign in as the test user in a private browser window, open **admin.microsoft.com**, and observe which sections are visible and which tasks (for example, billing) are unavailable
- [ ] As the test user, reset the password of a second test account to confirm the role works as intended
- [ ] Connect to Microsoft Graph PowerShell as the Global Administrator and run `Get-MgRoleManagementDirectoryRoleAssignment` to verify the Helpdesk Administrator assignment exists

**Success criteria:** The test user can access the admin center, can reset a non-admin password, cannot open Billing, and the role assignment is visible both in the portal and in PowerShell output.

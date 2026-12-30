# Chapter 3 — Managing Users, Groups, and Licenses in Microsoft Entra ID
## Hands-on Lab: Bulk-create users, dynamic group, group-based licensing

In this lab you will build a small, realistic provisioning pipeline: bulk-create users, organize them with a dynamic group, and license them through the group.

**Prerequisites:** A Microsoft 365 trial or test tenant, Global Administrator or User Administrator + License Administrator rights, at least a few Microsoft 365 E3 (or equivalent) licenses available, and the Microsoft Graph PowerShell SDK installed (`Install-Module Microsoft.Graph`).

### Part 1: Bulk-create users

- [ ] Create a CSV file with five test users, with columns for DisplayName, UserPrincipalName, MailNickname, Department, JobTitle, and UsageLocation; set three users to Department = `Sales` with data consistent with a Canadian office, and UsageLocation = `CA` for all five
- [ ] Connect to Microsoft Graph: `Connect-MgGraph -Scopes "User.ReadWrite.All"`
- [ ] Run the chapter's bulk-import script to create all five users; fix any errors (the usual culprit is a duplicate UPN or a missing usage location) and re-run only for the failed rows

### Part 2: Create a dynamic group

- [ ] In the Entra admin center, create a security group named `SG-Sales-Auto` with **Dynamic User** membership
- [ ] Use this rule and validate it against your new users: `(user.department -eq "Sales") -and (user.usageLocation -eq "CA")`
- [ ] Wait a few minutes, then open the group's **Members** page and confirm the three Sales users appear automatically (if nobody appears, check that the property values match exactly — dynamic rules are case-insensitive but not typo-tolerant)

### Part 3: Apply group-based licensing

- [ ] In the Microsoft 365 admin center, go to **Billing → Licenses → Assign licenses**, search for `SG-Sales-Auto`, and select the subscription
- [ ] Expand the license, disable one service plan of your choice (for example, Viva Engage) to prove plan-level control works, and select **Assign licenses**
- [ ] Save, wait for processing, then open one Sales user's **Licenses** page and confirm the license shows as inherited from the group
- [ ] Remove one user from Sales by changing their department to `Support` with `Update-MgUser`; after dynamic membership recalculates, confirm the license is removed automatically
- [ ] Deliberately cause an error: assign a conflicting second license directly to one Sales user, locate the resulting error state (MutuallyExclusiveViolation) on the user's Licenses page, and resolve it by removing the direct assignment

### Part 4: Clean up

- [ ] Delete the lab users with `Remove-MgUser`, restore one of them from **Deleted users** to prove the 30-day recovery path, then delete the group

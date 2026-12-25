# Chapter 17 — Power Platform and Microsoft Viva Administration
## Hands-on Lab: Power Platform data policy and environment governance

**Prerequisites:** A trial tenant with Power Platform access (the default environment exists in every tenant).

### Part 1 — Environments and creation control

- [ ] Open **admin.powerplatform.microsoft.com**; under **Manage → Environments**, identify the **Default** environment and note who can build in it
- [ ] Go to **Manage → Tenant settings** and review the environment-creation assignments; in a lab tenant, set Developer environment creation to **Only specific admins** and confirm the change (this setting now governs only the creation of *managed* developer environments: unmanaged developer environments are deprecated)

### Part 2 — Data policy

- [ ] Go to **Data protection and privacy → Data policy** and create a policy scoped to your lab environment
- [ ] Move the SharePoint connector to **Business** and a personal connector (e.g., Gmail) to **Non-Business**; confirm you understand the enforcement: one app cannot use both
- [ ] Add the **HTTP** connector to **Blocked**
- [ ] In PowerShell, run `Get-DlpPolicy` and confirm your policy appears

### Part 3 — Orphaned flow drill

- [ ] In PowerShell: `Get-AdminFlow -EnvironmentName "<default-env-id>" | Select-Object DisplayName, Owner` — inventory owners
- [ ] Practice the takeover: `Set-AdminFlowOwnerRole` with `-RoleName CanEdit` on a test flow, assigning it to your admin account
- [ ] Run `Get-AdminFlowAtRiskOfSuspension -EnvironmentName "<env-id>"` (confirm the parameter set with `Get-Help Get-AdminFlowAtRiskOfSuspension` in your module version) and interpret the result

### Part 4 — Viva roles

- [ ] In the M365 admin center, open **Roles → Role assignments** and locate **Knowledge Administrator**; assign it to your test admin (lab only)
- [ ] In **Settings → Org settings → Viva Insights**, review the privacy settings, especially the minimum group size

### Clean up

- [ ] Delete the lab data policy (or leave it scoped to the lab environment and document why), and revert the tenant-settings change if the tenant is shared

# Chapter 7 — SharePoint Online and OneDrive Administration
## Hands-on Lab: Communication site, per-site sharing lockdown, OneDrive retention

**Scenario:** Contoso needs an intranet news site, must lock down external sharing on the Finance site, and wants deleted-user OneDrive content kept for a full year.

### Part A — Create a communication site

- [ ] In the SharePoint admin center, go to **Sites → Active sites → Create → Communication site**
- [ ] Choose the **Topic** design, name it **Company News**, URL `/sites/CompanyNews`, and set yourself as owner
- [ ] Click **Finish** and wait for provisioning to complete
- [ ] Alternative — PowerShell:
  ```powershell
  Connect-SPOService -Url https://contoso-admin.sharepoint.com
  New-SPOSite -Url https://contoso.sharepoint.com/sites/CompanyNews `
    -Owner admin@contoso.com -Title "Company News" `
    -Template "SITEPAGEPUBLISHING#0" -StorageQuota 5120
  ```

### Part B — Restrict external sharing on one site

- [ ] Confirm the tenant sharing level under **Policies → Sharing** is **New and existing guests** (so other collaboration sites can still share)
- [ ] Tighten the Finance site specifically:
  ```powershell
  Set-SPOSite -Identity https://contoso.sharepoint.com/sites/Finance `
    -SharingCapability Disabled
  ```
- [ ] Verify:
  ```powershell
  Get-SPOSite -Identity https://contoso.sharepoint.com/sites/Finance |
    Select-Object Url, SharingCapability
  ```
- [ ] Try sharing a Finance file with an external address from the site UI — the option should be unavailable, proving per-site settings override the tenant default toward restriction

### Part C — Set OneDrive retention

- [ ] In the SharePoint admin center, open **Settings → Retention**
- [ ] Set **Days to retain files a deleted user's OneDrive** to **365** and save
- [ ] Confirm in PowerShell:
  ```powershell
  Set-SPOTenant -OrphanedPersonalSitesRetentionPeriod 365
  Get-SPOTenant | Select-Object OrphanedPersonalSitesRetentionPeriod
  ```
- [ ] Review the access delegation setting under **More features → User profiles → Open → My Site Settings → Setup My Sites → My Site Cleanup** (**Enable access delegation**) and record whether it is on for your tenant

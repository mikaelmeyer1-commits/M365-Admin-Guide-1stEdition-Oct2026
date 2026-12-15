# Chapter 12 — Retention, Records, eDiscovery, and Audit in Microsoft Purview
## Hands-on Lab: 7-year retention policy, custodian hold, and a content search export

**Scenario:** Finance correspondence must be kept for seven years across Exchange and SharePoint. A custodian involved in a review must have their mailbox preserved, and you must find and export messages about "Project Falcon" from 2025.

### Part 1 — Create the retention policy in the Purview portal

- [ ] Sign in to **purview.microsoft.com** with a Compliance Administrator account
- [ ] Open **Data Lifecycle Management → Retention policies** and select **New retention policy**
- [ ] Name it **Finance – Retain 7 years** and add a description citing the finance records requirement
- [ ] Choose **Static** scope for the lab, then select locations: turn on **Exchange email** (include all recipients) and **SharePoint sites** (include all sites); leave OneDrive and Teams off for this lab
- [ ] On the settings page choose **Retain items for a specific period → 7 years**, starting from when items were created, and select **Delete items automatically** at the end of the period
- [ ] Review and create the policy (it can take up to seven days for a retention policy to fully apply across Exchange; SharePoint settings usually apply faster)

Equivalent PowerShell:

```powershell
Connect-IPPSSession -UserPrincipalName admin@contoso.com

New-RetentionCompliancePolicy -Name "Finance-Retain-7-Years" `
  -ExchangeLocation All -SharePointLocation All -Enabled $true

New-RetentionComplianceRule -Policy "Finance-Retain-7-Years" `
  -Name "Retain 7 years then delete" `
  -RetentionDuration 2555 `
  -ExpirationDateOption CreationAgeInDays `
  -RetentionComplianceAction KeepAndDelete
```

(2555 days ≈ 7 years. Verify the resulting rule in the portal; parameter combinations vary by workload.)

### Part 2 — Create an eDiscovery case and place a custodian on hold

- [ ] In the Purview portal, open **Solutions → eDiscovery → Cases** and select **New case**
- [ ] Name the case **Falcon Review 2026**, add a description, and save
- [ ] Open the case and go to **Custodians → Add custodian**; search for and add the finance employee involved in the review, and confirm their mailbox and OneDrive are added as data sources
- [ ] Go to **Holds → Create hold**; name it **Hold – Falcon custodian**
- [ ] Select the custodian's mailbox as the location; for the lab, create an **infinite hold** (hold all content) — in production, prefer a query-based hold to limit scope
- [ ] Create the hold and confirm its status shows **On**

Equivalent PowerShell pattern for a case hold (names vary by tenant):

```powershell
New-CaseHoldPolicy -Name "Hold-Falcon" -Case "Falcon Review 2026" `
  -ExchangeLocation custodian@contoso.com
New-CaseHoldRule -Name "Hold-Falcon-Rule" -Policy "Hold-Falcon"
```

### Part 3 — Run a content search and export

- [ ] In the case, go to **Searches → New search**
- [ ] Select the custodian's mailbox (or create a standalone search in the eDiscovery solution and pick the same locations)
- [ ] Enter the KeyQL query: `(sent>=2025-01-01 AND sent<=2025-12-31) AND "Project Falcon"`
- [ ] Run the search and review the **estimate**: item count and total size; refine the query if the estimate is far larger than expected
- [ ] Select **Export results**; choose to export original items with a report (include the results CSV and a summary report), and select a single PST if requested by counsel
- [ ] Export the results directly from the case in the browser (the classic eDiscovery Export tool and its export key were retired with the classic experiences — exports now download from the unified experience) and store the export in your matter folder; record the search statistics for the case file

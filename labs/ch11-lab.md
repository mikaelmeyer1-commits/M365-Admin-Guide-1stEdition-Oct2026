# Chapter 11 — Information Protection and Data Loss Prevention with Microsoft Purview
## Hands-on Lab: "Confidential" label with encryption plus a DLP policy for payment cards

**Scenario:** Your organization wants a "Confidential" label that encrypts documents for employees only, and a DLP policy that blocks external sharing of credit card numbers stored in SharePoint and OneDrive, with a policy tip explaining the block.

### Part 1 — Create the label in the Purview portal

- [ ] Open **purview.microsoft.com** and sign in with an account holding the Compliance Administrator role
- [ ] Navigate to **Information Protection → Labels** and select **Create a label**
- [ ] Name the label **Confidential**, with a display name of **Confidential** and a description for users explaining when to use it; select **Next**
- [ ] On the scope page, enable **Files & other data assets** and **Emails** (the other scopes are **Meetings** and **Groups & sites**); select **Next**
- [ ] Enable **Apply encryption** and select **Configure encryption settings**
- [ ] Choose **Assign permissions now** (admin-defined); set content to never expire and allow offline access for a limited number of days if your policy requires it
- [ ] Under permissions, add **All employees** (use the option to add all users in your tenant) and assign the **Co-Author** preset; select **Next**
- [ ] Optionally enable **Apply content marking** and add a footer reading **Confidential — Internal use only**; select **Next**
- [ ] Leave auto-labeling off for this lab, review the settings, and select **Create label**

### Part 2 — Publish the label

- [ ] Go to **Information Protection → Label policies** and select **Publish label**
- [ ] Choose the **Confidential** label you created
- [ ] Scope the policy to all users for the lab
- [ ] On the policy settings page, set a **default label** of Confidential for documents if your test scenario requires it, and enable **Users must provide justification to remove a label or lower its classification**
- [ ] Name the policy **Publish – Confidential**, review, and submit; allow time for the policy to replicate (new label policies can take several hours to appear in clients, up to 24 hours)

### Part 3 — Script the same work with PowerShell

- [ ] Connect and create a label and policy:
  ```powershell
  Connect-IPPSSession -UserPrincipalName admin@contoso.com

  New-Label -Name "Confidential_Lab" -DisplayName "Confidential" `
    -Tooltip "Use for internal business information" `
    -EncryptionEnabled $true -EncryptionPromptUser $false `
    -EncryptionProtectionType Template `
    -EncryptionRightsDefinitions "contoso.com:VIEW,EDIT,PRINT" `
    -ContentType File,Email

  New-LabelPolicy -Name "Publish-Confidential" -Labels "Confidential_Lab" `
    -ExchangeLocation All -SharePointLocation All -OneDriveLocation All
  ```
  (The exact permission strings depend on your tenant; in production, verify the resulting settings in the portal.)

### Part 4 — Build the DLP policy

- [ ] In the Purview portal, go to **Data Loss Prevention → Policies** and select **Create policy**
- [ ] Choose **Custom → Custom policy** and select **Next**
- [ ] Name it **Block – Credit cards in SharePoint and OneDrive** and add a description
- [ ] On the locations page, turn on **SharePoint sites** and **OneDrive accounts**; turn off Exchange and Teams for this lab
- [ ] Create a rule named **Credit card – high confidence**:
  - Condition: **Content contains → Sensitive information types → Credit Card Number**, minimum count **1**, confidence **High**
  - Second condition: **Content is shared from Microsoft 365 → with people outside my organization** (if available in your rule layout, or scope the action to external sharing)
  - Action: **Restrict access or encrypt the content → Block users from accessing the content / block sharing**, and enable **User overrides** so users can override with a business justification (for the second iteration of the lab, you will tighten this)
- [ ] Enable the **policy tip** and enter text such as: *"This file appears to contain payment card numbers. Sharing it outside the organization is blocked by policy."*
- [ ] Configure incident reports to notify the compliance team and set severity to **High**
- [ ] Finish the wizard with the policy in **simulation mode with policy tips**; review matches in **Activity explorer** for a few days before switching to **Turn it on**

Equivalent PowerShell for the policy core (kept in simulation mode, like the portal lab — switch to `Enable` only after reviewing matches):

```powershell
New-DlpCompliancePolicy -Name "Block-CreditCards-SP-OD" `
  -SharePointLocation All -OneDriveLocation All -Mode TestWithNotifications

New-DlpComplianceRule -Policy "Block-CreditCards-SP-OD" `
  -Name "Credit card - high confidence" `
  -ContentContainsSensitiveInformation @{Name="Credit Card Number"; MinCount="1"; ConfidenceLevel="High"} `
  -AccessScope NotInOrganization `
  -BlockAccess $true -NotifyUser SiteAdmin,LastModifier `
  -GenerateIncidentReport Admin -IncidentReportContent All
```

(Confirm the notification and incident-report values against `Get-Help New-DlpComplianceRule` in your tenant before production use; the portal lab above is the reference behavior.)

### Part 5 — Test

- [ ] Create a test document containing a valid-format test card number (use an approved test value such as 4111 1111 1111 1111) and upload it to a test SharePoint site
- [ ] Confirm the document is flagged in Activity explorer and that a policy tip appears on the file
- [ ] Try sharing it externally: the share should be blocked or require an override justification, per your settings

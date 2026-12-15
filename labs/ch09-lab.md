# Chapter 9 — Protecting Email and Collaboration with Microsoft Defender for Office 365
## Hands-on Lab: Strict preset, custom anti-phishing policy, false-positive workflow

**Scenario:** You are the messaging security administrator for Contoso. A recent BEC attempt targeted the finance department using a lookalike domain. You will strengthen protection for a pilot group, build a targeted policy, and practice the false-positive workflow.

**Prerequisites:** A Microsoft 365 test tenant with Defender for Office 365 Plan 2 (or a trial), an account with the Security Administrator role, a pilot security group named `MDO-Pilot` containing two test users, and Exchange Online PowerShell connected.

### Part A: Enable the Strict preset for the pilot group

- [ ] Sign in to **https://security.microsoft.com** as a Security Administrator
- [ ] Go to **Email & collaboration → Policies & rules → Threat policies → Preset Security Policies**
- [ ] Select **Strict protection** and then **Manage protection settings**
- [ ] Under **Apply Exchange Online protection**, choose **Specific recipients**, add the **MDO-Pilot** group, and select **Next**
- [ ] Under **Apply Defender for Office 365 protection**, add **MDO-Pilot** again and select **Next**; on the **Impersonation protection** pages, add the users and domains to protect and any trusted senders/domains not to flag (or select **Next** to skip them for this lab), then review and select **Confirm**
- [ ] In PowerShell, run `Get-EOPProtectionPolicyRule` and `Get-ATPProtectionPolicyRule` to view the rules created for the preset

### Part B: Create a custom anti-phishing policy with impersonation protection

- [ ] Run in PowerShell:
  ```powershell
  New-AntiPhishPolicy -Name "Pilot Impersonation Watch" `
    -EnableTargetedUserProtection $true `
    -TargetedUsersToProtect "Finance Lead;finlead@contoso.com" `
    -TargetedUserProtectionAction Quarantine `
    -EnableOrganizationDomainsProtection $true `
    -EnableMailboxIntelligence $true `
    -EnableMailboxIntelligenceProtection $true `
    -MailboxIntelligenceProtectionAction Quarantine `
    -PhishThresholdLevel 2
  ```
- [ ] Scope the policy:
  ```powershell
  New-AntiPhishRule -Name "Pilot Impersonation Watch" `
    -AntiPhishPolicy "Pilot Impersonation Watch" `
    -SentToMemberOf "MDO-Pilot" -Enabled $true
  ```
- [ ] In the Defender portal, open **Threat policies → Anti-phishing**, select the new policy, and confirm the impersonation section lists the protected user and enabled mailbox intelligence

### Part C: Submit a false positive for release

- [ ] In the portal, go to **Email & collaboration → Review → Quarantine** and locate a test message quarantined as spam that should have been delivered (if none exists, send a message from an external test account that triggers a spam verdict)
- [ ] Select the message, choose **Release message**, add the pilot user as recipient, and select the option to submit the message to Microsoft for analysis
- [ ] Open **Actions & submissions → Submissions → Email** tab and locate your submission; note the status
- [ ] In the portal, open **Threat policies → Tenant Allow/Block Lists → Domains & addresses** and add the sender with an expiration of 7 days; note that this is a temporary measure while Microsoft analysis completes

**Validation:** The pilot group is covered by the Strict preset, the custom policy shows in the portal with impersonation protection enabled, and the false positive appears under Submissions with a tracking status.

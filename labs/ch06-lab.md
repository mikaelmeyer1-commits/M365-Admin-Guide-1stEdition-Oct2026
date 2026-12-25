# Chapter 6 — Exchange Online Administration
## Hands-on Lab: Shared mailbox, outbound disclaimer, and attachment blocking

**Scenario:** Contoso's support team needs a shared mailbox, and compliance requires a legal disclaimer on all outbound mail plus a block on executable attachments sent to external recipients.

### Part A — Create a shared mailbox with delegates

- [ ] Connect to Exchange Online PowerShell: `Connect-ExchangeOnline -UserPrincipalName admin@contoso.com`
- [ ] Create the shared mailbox:
  ```powershell
  New-Mailbox -Shared -Name "Customer Support" -DisplayName "Customer Support" `
    -Alias support -UserPrincipalName support@contoso.com
  ```
- [ ] Grant two delegates Full Access and Send As:
  ```powershell
  Add-MailboxPermission -Identity support@contoso.com -User ana@contoso.com `
    -AccessRights FullAccess -InheritanceType All
  Add-RecipientPermission -Identity support@contoso.com -Trustee ana@contoso.com `
    -AccessRights SendAs -Confirm:$false
  ```
- [ ] In the Microsoft 365 admin center, block sign-in for the `support@contoso.com` account
- [ ] Verify mailbox creation and usage stats:
  ```powershell
  Get-Mailbox -Identity support@contoso.com | Select-Object DisplayName, RecipientTypeDetails
  Get-MailboxStatistics -Identity support@contoso.com
  ```

### Part B — Transport rule: disclaimer + block executables

- [ ] Create the disclaimer rule in PowerShell (applied to mail sent outside the organization):
  ```powershell
  New-TransportRule -Name "Outbound legal disclaimer" `
    -FromScope InOrganization -SentToScope NotInOrganization `
    -ApplyHtmlDisclaimerLocation Append `
    -ApplyHtmlDisclaimerText "This message is confidential and intended only for the named recipient. If you received it in error, please notify the sender and delete it." `
    -ApplyHtmlDisclaimerFallbackAction Wrap
  ```
- [ ] Create the attachment-blocking rule:
  ```powershell
  New-TransportRule -Name "Block executable attachments outbound" `
    -SentToScope NotInOrganization `
    -AttachmentExtensionMatchesWords exe, com, scr, bat, ps1, vbs, js, msi `
    -RejectMessageReasonText "Executable attachments are not permitted by company policy." `
    -RejectMessageEnhancedStatusCode "5.7.1"
  ```
- [ ] Alternatively, build both rules in the EAC under **Mail flow → Rules** to see how each PowerShell parameter maps to a condition or action in the wizard
- [ ] Test: send an external message from a test account and confirm the disclaimer appears at the bottom; then attach a text file renamed to `.exe` (rename a copy of a harmless file — do not use real executables) and confirm the message is rejected with your explanation
- [ ] Trace both test messages in **Mail flow → Message trace** and locate the rule-related events in the details

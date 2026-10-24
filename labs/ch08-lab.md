# Chapter 8 — Microsoft Teams Administration
## Hands-on Lab: Meeting policy, app blocking, shared channel pilot

**Scenario:** Contoso IT wants executives' meetings protected, a distraction app blocked everywhere, and a shared channel pilot enabled.

### Part A — Create and assign a custom meeting policy

- [ ] Connect in PowerShell: `Connect-MicrosoftTeams`
- [ ] Create the policy:
  ```powershell
  New-CsTeamsMeetingPolicy -Identity "Exec Meetings" `
    -AllowCloudRecording $true -AllowTranscription $true `
    -AutoAdmittedUsers InvitedUsers
  ```
- [ ] Assign it to the executive group members (individually here; in production prefer **Group policy assignments**):
  ```powershell
  Grant-CsTeamsMeetingPolicy -Identity exec@contoso.com -PolicyName "Exec Meetings"
  Get-CsOnlineUser -Identity exec@contoso.com | Select-Object TeamsMeetingPolicy
  ```
- [ ] Cross-check in the admin center under **Meetings → Meeting policies** that "Exec Meetings" shows recording and transcription on

### Part B — Block a third-party app tenant-wide

- [ ] In the Teams admin center, go to **Teams apps → Manage apps**
- [ ] Search for the app to block, open it, and set **Status** to **Blocked** (blocking at this level prevents use across the tenant regardless of app permission policies)
- [ ] Alternatively, to block by policy: go to **Teams apps → Permission policies**, edit **Global (Org-wide default)**, set **Third-party apps** to **Block specific apps and allow others**, and add the app
- [ ] Confirm the change by checking that the app no longer appears as installable for a test user

### Part C — Enable a shared channel

- [ ] Go to **Teams → Teams policies → Global (Org-wide default)** and turn on **Create shared channels** and **Invite external users to shared channels**
- [ ] In the Entra admin center, open **External Identities → Cross-tenant access settings**, add the partner organization, and under **B2B direct connect** set inbound and outbound access to **Allow** for the pilot
- [ ] In Teams (as a pilot user), create a channel in a test team and choose **Shared** as the channel type; add an internal user and confirm the channel provisions with its own SharePoint site
- [ ] Record what still must happen before external users can be added: the partner tenant must allow inbound B2B direct connect from your tenant

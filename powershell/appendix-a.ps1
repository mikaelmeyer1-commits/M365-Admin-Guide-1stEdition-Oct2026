<#
================================================================================
 Microsoft 365 Administration — The Complete Study Guide (First Edition, December 2026)
 Appendix A: PowerShell Quick Reference — companion script
 Author : Mikaël Meyer, BBA, MSc.
 Source : Appendix A of the book, converted to a commented, runnable script.
================================================================================

 SAFETY NOTE — READ BEFORE RUNNING ANYTHING
 --------------------------------------------------------------------------------
 This file is a reference, not a batch job. Do NOT press "Run All."
 Read each command, understand what it does, adapt the tenant-specific values
 (contoso.com addresses, group IDs, SKU IDs, site URLs) to your environment,
 and test in a lab or developer tenant first — never in production.
 Several commands in this file change or delete objects (disable accounts,
 remove users, change sharing settings). The book's rule applies everywhere:
 connect safely, run one read first, then make changes.

 General habits (from the appendix):
  - Install modules from the PowerShell Gallery with Install-Module and keep
    them current with Update-Module.
  - When several modules are installed side by side, prefer opening a fresh
    session for each administrative workload to avoid cmdlet name collisions.

 Execution policy note:
 If script execution is blocked, inspect the effective settings first with
 Get-ExecutionPolicy -List. On a personally managed workstation, and only
 where your organization permits it, Set-ExecutionPolicy -ExecutionPolicy
 RemoteSigned -Scope CurrentUser is a common setting -- but execution policy
 is not a security boundary, and Group Policy can override the CurrentUser
 scope. Never work around an organizational execution-policy requirement;
 ask your endpoint or security administrators. The Microsoft Graph
 PowerShell SDK and the modern Exchange Online module use certificate- and
 token-based authentication and work on Windows PowerShell 5.1 and
 PowerShell 7.
================================================================================
#>

# =============================================================================
# A.1  MICROSOFT GRAPH POWERSHELL SDK
# =============================================================================
# The Graph PowerShell SDK is the strategic replacement for the retired
# Azure AD (MSOnline and AzureAD) modules. Install it once, connect with only
# the scopes you need, and follow the least-privilege principle: a read-only
# session cannot be tricked into making a change.

# --- Install and connect -----------------------------------------------------

# Install the SDK
Install-Module Microsoft.Graph -Scope CurrentUser

# Connect interactively with scopes
Connect-MgGraph -Scopes "User.ReadWrite.All","Group.ReadWrite.All","Directory.Read.All"

# See the current session and granted scopes
Get-MgContext

# Disconnect
Disconnect-MgGraph

# Find commands for a noun
Get-Command -Module Microsoft.Graph.Users -Name "*user*"

# --- Users -------------------------------------------------------------------

# List all users (name, UPN)
Get-MgUser -All -Property DisplayName, UserPrincipalName

# Get one user
Get-MgUser -UserId "adele@contoso.com"

# Create a user
New-MgUser -DisplayName "Adele Vance" -UserPrincipalName "adele@contoso.com" -MailNickname "adele" -AccountEnabled:$true -PasswordProfile @{ Password = "<strong-password>"; ForceChangePasswordNextSignIn = $true }

# Disable an account
Update-MgUser -UserId "adele@contoso.com" -AccountEnabled:$false

# Remove a user (soft delete)
Remove-MgUser -UserId "adele@contoso.com"

# List a user's group memberships
Get-MgUserMemberOf -UserId "adele@contoso.com"

# List a user's registered MFA methods
Get-MgUserAuthenticationMethod -UserId "adele@contoso.com"

# Microsoft Entra PowerShell equivalents
# (connect with Connect-Entra -Scopes "User.ReadWrite.All","UserAuthenticationMethod.Read.All"):
#   Get-EntraUser -All
#   Get-EntraUser -UserId "adele@contoso.com"
#   New-EntraUser -DisplayName "Adele Vance" -UserPrincipalName "adele@contoso.com" -MailNickname "adele" -AccountEnabled:$true -PasswordProfile $passwordProfile
#   Get-EntraUserAuthenticationMethod -UserId "adele@contoso.com"
# Note: New-EntraUser takes a password-profile object — define it first:
#   $passwordProfile = New-Object -TypeName Microsoft.Open.AzureAD.Model.PasswordProfile
#   $passwordProfile.Password = "<strong-password>"

# --- Groups ------------------------------------------------------------------

# List groups
Get-MgGroup -All -Property DisplayName, GroupTypes, SecurityEnabled

# Create a security group
New-MgGroup -DisplayName "Finance" -MailEnabled:$false -SecurityEnabled:$true -MailNickname "finance"

# Add a member (replace the placeholder IDs with real object IDs)
New-MgGroupMember -GroupId "<groupId>" -DirectoryObjectId "<userId>"

# List group members
Get-MgGroupMember -GroupId "<groupId>" -All

# Create a Microsoft 365 group
New-MgGroup -DisplayName "Project Falcon" -MailEnabled:$true -SecurityEnabled:$false -MailNickname "projectfalcon" -GroupTypes @("Unified")

# Assign a group owner
New-MgGroupOwnerByRef -GroupId "<groupId>" -BodyParameter @{ "@odata.id" = "https://graph.microsoft.com/v1.0/users/<userId>" }

# Microsoft Entra PowerShell equivalents:
#   Get-EntraGroup -All
#   Get-EntraGroup -Filter "displayName eq 'Finance'"
#   Get-EntraGroupMember -GroupId <groupId>
#   Add-EntraGroupMember -GroupId <groupId> -MemberId <userId>

# --- Licenses ----------------------------------------------------------------

# List license SKUs in the tenant
Get-MgSubscribedSku | Select-Object SkuPartNumber, ConsumedUnits, @{ n = "Total"; e = { $_.PrepaidUnits.Enabled } }

# See a user's licenses
Get-MgUserLicenseDetail -UserId "adele@contoso.com"

# Assign a license (usage location required)
Set-MgUserLicense -UserId "adele@contoso.com" -AddLicenses @(@{ SkuId = "<skuId>" }) -RemoveLicenses @()

# Set a user's usage location first
Update-MgUser -UserId "adele@contoso.com" -UsageLocation "CA"

# Remove a license
Set-MgUserLicense -UserId "adele@contoso.com" -AddLicenses @() -RemoveLicenses @("<skuId>")


# =============================================================================
# A.2  EXCHANGE ONLINE POWERSHELL
# =============================================================================
# Exchange Online PowerShell (the EXO V3 module) manages mailboxes, mail flow,
# and Exchange protection settings.

# --- Connect -----------------------------------------------------------------

Install-Module ExchangeOnlineManagement -Scope CurrentUser
Connect-ExchangeOnline -UserPrincipalName admin@contoso.com
# Work...
Disconnect-ExchangeOnline -Confirm:$false

# --- Common commands ---------------------------------------------------------

# List mailboxes
Get-Mailbox -ResultSize Unlimited | Select-Object DisplayName, PrimarySmtpAddress, RecipientTypeDetails

# Mailbox statistics (size, item count)
Get-MailboxStatistics -Identity "adele@contoso.com" | Select-Object DisplayName, TotalItemSize, ItemCount

# Create a shared mailbox
New-Mailbox -Shared -Name "Invoices" -DisplayName "Invoices" -Alias invoices

# Grant Full Access to a shared mailbox
Add-MailboxPermission -Identity "invoices@contoso.com" -User "adele@contoso.com" -AccessRights FullAccess -AutoMapping $true

# Grant Send As
Add-RecipientPermission -Identity "invoices@contoso.com" -Trustee "adele@contoso.com" -AccessRights SendAs

# Convert a user mailbox to shared
Set-Mailbox -Identity "leaver@contoso.com" -Type Shared

# Set mailbox quotas
Set-Mailbox -Identity "adele@contoso.com" -ProhibitSendQuota 49GB -IssueWarningQuota 48GB

# Enable the archive mailbox
Enable-Mailbox -Identity "adele@contoso.com" -Archive

# Place a mailbox on Litigation Hold
Set-Mailbox -Identity "exec@contoso.com" -LitigationHoldEnabled $true -LitigationHoldDuration 2555

# Set an automatic reply
Set-MailboxAutoReplyConfiguration -Identity "adele@contoso.com" -AutoReplyState Enabled -InternalMessage "I am away." -ExternalMessage "I am away."

# Trace a message (current V2 cmdlet, replacing the legacy Get-MessageTrace).
# It searches up to 90 days of transport data, in windows of at most 10 days per query;
# it returns 1,000 results by default (maximum 5,000 via -ResultSize), and older records are
# reached by paging with -StartingRecipientAddress.
Get-MessageTraceV2 -SenderAddress "sender@fabrikam.com" -RecipientAddress "adele@contoso.com" -StartDate (Get-Date).AddDays(-2) -EndDate (Get-Date)

# Release a quarantined message to all original recipients (find it first with Get-QuarantineMessage)
Release-QuarantineMessage -Identity <Identity> -ReleaseToAll

# Detailed trace for one message
Get-MessageTraceDetailV2 -MessageTraceId "<id>" -RecipientAddress "adele@contoso.com"

# List transport (mail flow) rules
Get-TransportRule | Select-Object Name, State, Priority

# Create a transport rule
New-TransportRule -Name "Tag external mail" -FromScope NotInOrganization -ApplyHtmlDisclaimerLocation Prepend -ApplyHtmlDisclaimerText "<p style='color:red'>CAUTION: External email</p>"

# Disable a transport rule
Disable-TransportRule -Identity "Tag external mail"

# List accepted domains
Get-AcceptedDomain

# List connectors
Get-InboundConnector; Get-OutboundConnector

# Check anti-spam policy
Get-HostedContentFilterPolicy | Select-Object Name, SpamAction, BulkThreshold


# =============================================================================
# A.3  SHAREPOINT ONLINE MANAGEMENT SHELL
# =============================================================================
# The SharePoint Online Management Shell (module
# Microsoft.Online.SharePoint.PowerShell) administers tenants and site
# collections.

# --- Connect -----------------------------------------------------------------

Install-Module Microsoft.Online.SharePoint.PowerShell -Scope CurrentUser
Connect-SPOService -Url https://contoso-admin.sharepoint.com

# --- Common commands ---------------------------------------------------------

# List site collections
Get-SPOSite -Limit All | Select-Object Url, Title, StorageUsageCurrent, SharingCapability

# Site details
Get-SPOSite -Identity https://contoso.sharepoint.com/sites/finance

# Create a team site (not group-connected)
New-SPOSite -Url https://contoso.sharepoint.com/sites/projects -Owner admin@contoso.com -StorageQuota 10240 -Template "STS#3" -Title "Projects"

# Set a site's storage quota
Set-SPOSite -Identity https://contoso.sharepoint.com/sites/finance -StorageQuota 51200

# Lock a site (no access)
Set-SPOSite -Identity https://contoso.sharepoint.com/sites/old -LockState NoAccess

# Add a site collection admin
Set-SPOUser -Site https://contoso.sharepoint.com/sites/finance -LoginName "cfo@contoso.com" -IsSiteCollectionAdmin $true

# View tenant sharing settings
Get-SPOTenant | Select-Object SharingCapability, DefaultSharingLinkType, RequireAnonymousLinksExpireInDays

# Restrict external sharing to specific domains
Set-SPOTenant -SharingDomainRestrictionMode AllowList -SharingAllowedDomainList "fabrikam.com"

# Disable external sharing tenant-wide
Set-SPOTenant -SharingCapability Disabled

# View OneDrive tenant settings
Get-SPOTenant | Select-Object OneDriveStorageQuota, OrphanedPersonalSitesRetentionPeriod

# Check a file's sensitivity label (after Connect-SPOService)
Get-FileSensitivityLabelInfo -FileUrl "https://contoso.sharepoint.com/sites/finance/Shared Documents/Document.docx"

# List deleted sites (recycle bin)
Get-SPODeletedSite -Limit All

# Restore a deleted site
Restore-SPODeletedSite -Identity https://contoso.sharepoint.com/sites/finance

# List tenant app catalog apps (with the app catalog configured)
Get-SPOAppInfo


# =============================================================================
# A.4  MICROSOFT TEAMS POWERSHELL
# =============================================================================
# The Teams module manages users' Teams settings, policies, and telephony
# configuration.

# --- Connect -----------------------------------------------------------------

Install-Module MicrosoftTeams -Scope CurrentUser
Connect-MicrosoftTeams

# --- Common commands ---------------------------------------------------------

# List Teams users
Get-CsOnlineUser | Select-Object DisplayName, UserPrincipalName, TeamsUpgradeEffectiveMode

# One user's policy assignments
Get-CsOnlineUser -Identity "adele@contoso.com" | Select-Object TeamsMeetingPolicy, TeamsMessagingPolicy, TeamsCallingPolicy

# Grant a meeting policy
Grant-CsTeamsMeetingPolicy -Identity "adele@contoso.com" -PolicyName "AllOn"

# Create a custom meeting policy
New-CsTeamsMeetingPolicy -Identity "NoAnonymousJoin" -AllowAnonymousUsersToJoinMeeting $false

# Grant a messaging policy
Grant-CsTeamsMessagingPolicy -Identity "adele@contoso.com" -PolicyName "RestrictedChat"

# List teams (via Graph)
Get-MgGroup -Filter "resourceProvisioningOptions/Any(x:x eq 'Team')" -All

# Assign a phone number (Calling Plans)
Set-CsPhoneNumberAssignment -Identity "adele@contoso.com" -TelephoneNumber "+15145550123" -NumberType CallingPlan

# List auto attendants
Get-CsAutoAttendant

# List call queues
Get-CsCallQueue

# Apply a dial plan
Grant-CsTenantDialPlan -Identity "adele@contoso.com" -PolicyName "CA-Montreal"

# Check a user's voice settings
Get-CsOnlineUser -Identity "adele@contoso.com" | Select-Object EnterpriseVoiceEnabled, OnlineVoiceRoutingPolicy


# =============================================================================
# A.5  SECURITY AND COMPLIANCE (PURVIEW) POWERSHELL
# =============================================================================
# The Security & Compliance session runs through the same Exchange Online
# module but connects to the compliance endpoint, exposing cmdlets for
# sensitivity labels, DLP, and retention.

# --- Connect -----------------------------------------------------------------

Connect-IPPSSession -UserPrincipalName admin@contoso.com

# --- Sensitivity labels ------------------------------------------------------

# List sensitivity labels
Get-Label | Select-Object DisplayName, Name, Guid

# Label details and settings
Get-Label -Identity "Confidential" | Format-List

# List label policies
Get-LabelPolicy | Select-Object Name, Labels, Mode

# Create a label policy
New-LabelPolicy -Name "Publish Confidential" -Labels "Confidential"


# --- DLP ---------------------------------------------------------------------

# List DLP policies
Get-DlpCompliancePolicy | Select-Object Name, Mode, Enabled

# List DLP rules
Get-DlpComplianceRule -Policy "PCI Protection" | Select-Object Name, Disabled

# Sensitive info types available
Get-DlpSensitiveInformationType | Select-Object Name, Publisher

# Create a DLP policy (basic, simulation mode — switch to Enable after reviewing matches)
New-DlpCompliancePolicy -Name "PCI Protection" -ExchangeLocation All -SharePointLocation All -OneDriveLocation All -TeamsLocation All -Mode TestWithNotifications

# Create a DLP rule
New-DlpComplianceRule -Name "Block cards externally" -Policy "PCI Protection" -ContentContainsSensitiveInformation @{ Name = "Credit Card Number"; MinCount = 1 } -BlockAccess $true

# View DLP policy tips settings
Get-DlpComplianceRule -Policy "PCI Protection" | Select-Object NotifyUser, GenerateIncidentReport

# --- Retention ---------------------------------------------------------------

# List retention policies
Get-RetentionCompliancePolicy | Select-Object Name, Enabled, Mode

# List retention rules in a policy
Get-RetentionComplianceRule -Policy "7-Year Finance" | Select-Object Name, RetentionDuration, RetentionComplianceAction

# Create a retention policy (Teams locations belong to a separate parameter set)
New-RetentionCompliancePolicy -Name "7-Year Finance" -ExchangeLocation All -SharePointLocation All -OneDriveLocation All -Enabled $true
New-RetentionCompliancePolicy -Name "7-Year Finance - Teams" -TeamsChannelLocation All -TeamsChatLocation All -Enabled $true

# Create a retention rule (keep 7 years, then delete)
New-RetentionComplianceRule -Name "Keep7Delete" -Policy "7-Year Finance" -RetentionDuration 2555 -RetentionComplianceAction KeepAndDelete
New-RetentionComplianceRule -Name "Keep7Delete-Teams" -Policy "7-Year Finance - Teams" -RetentionDuration 2555 -RetentionComplianceAction KeepAndDelete

# List retention labels
Get-ComplianceTag | Select-Object Name, RetentionDuration, RetentionAction

# eDiscovery cases list
Get-ComplianceCase | Select-Object Name, Status


# =============================================================================
# SAMPLE SCRIPT: EXPORT ALL USERS WITH THEIR LICENSES TO CSV
# =============================================================================
# A pattern you will adapt constantly: connect with least-privilege scopes,
# pull every user, resolve each user's license SKUs to friendly SKU part
# numbers, and write a flat CSV suitable for Excel or a license audit.
# It is read-only.

<#
.SYNOPSIS
    Exports every Microsoft 365 user and their assigned licenses to a CSV file.
.NOTES
    Requires: Microsoft.Graph PowerShell SDK
    Scopes  : User.Read.All, Organization.Read.All
#>

# 1. Connect with read-only scopes
Connect-MgGraph -Scopes "User.Read.All", "Organization.Read.All" -NoWelcome

# 2. Build a lookup of SKU IDs -> friendly names for this tenant
$skuLookup = @{}
Get-MgSubscribedSku -All | ForEach-Object {
    $skuLookup[$_.SkuId] = $_.SkuPartNumber
}

# 3. Get all enabled and disabled users with the properties we need
$users = Get-MgUser -All -Property DisplayName, UserPrincipalName, AccountEnabled, UsageLocation

# 4. For each user, resolve their license details into a readable list
$report = foreach ($user in $users) {
    $licenseDetails = Get-MgUserLicenseDetail -UserId $user.Id
    $licenseNames = @(foreach ($detail in $licenseDetails) {
        if ($skuLookup.ContainsKey($detail.SkuId)) {
            $skuLookup[$detail.SkuId]
        } else {
            $detail.SkuId
        }
    })

    [PSCustomObject]@{
        DisplayName       = $user.DisplayName
        UserPrincipalName = $user.UserPrincipalName
        AccountEnabled    = $user.AccountEnabled
        UsageLocation     = $user.UsageLocation
        LicenseCount      = $licenseNames.Count
        Licenses          = ($licenseNames -join "; ")
    }
}

# 5. Export and summarize
$outputPath = Join-Path $env:USERPROFILE "Documents\UserLicenses.csv"
$report | Sort-Object DisplayName | Export-Csv -Path $outputPath -NoTypeInformation -Encoding UTF8

Write-Host "Exported $($report.Count) users to $outputPath"
$unlicensed = $report | Where-Object { $_.LicenseCount -eq 0 }
Write-Host "Users without any license: $($unlicensed.Count)"

Disconnect-MgGraph

# How to adapt it: add -Filter "accountEnabled eq true"-style server filters
# for very large tenants, join the output with Get-MgUserMemberOf data to audit
# group-based licensing, or extend the custom object with
# LastPasswordChangeDateTime from Get-MgUser properties to feed a stale-account
# review. Always test against a single -UserId first when modifying the
# per-user loop.


# =============================================================================
# QUICK MODULE MAP
# =============================================================================
#  Module                    Install name                              Connect command
#  ------------------------  ----------------------------------------  ---------------------------------------------
#  Microsoft Graph           Microsoft.Graph                           Connect-MgGraph -Scopes ...
#    PowerShell                                                             (users, groups, licenses, devices, reports)
#  Exchange Online           ExchangeOnlineManagement               Connect-ExchangeOnline
#                                                                       (mailboxes, mail flow, message trace)
#  Security & Compliance     ExchangeOnlineManagement               Connect-IPPSSession
#    (Purview)                                                           (labels, DLP, retention, eDiscovery)
#  SharePoint Online         Microsoft.Online.SharePoint.           Connect-SPOService -Url https://<tenant>-admin.sharepoint.com
#                             PowerShell                               (sites, tenant sharing, storage)
#  Microsoft Teams           MicrosoftTeams                         Connect-MicrosoftTeams
#                                                                       (Teams policies, voice, phone numbers)
# =============================================================================

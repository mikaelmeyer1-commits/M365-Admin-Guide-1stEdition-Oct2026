# Chapter 5 — Authentication, Conditional Access, and Identity Protection
## Hands-on Lab: Build a Conditional Access policy requiring MFA for administrators, and enable SSPR

**Prerequisites:** A test tenant with Microsoft Entra ID P1 or P2 (trial is fine), a Global Administrator account, and a second test user with the User Administrator role assigned. Keep your Global Admin session signed in throughout — you will validate before enforcing.

### Part 1: The "Require MFA for admins" policy

- [ ] In the Entra admin center, browse to **Protection → Conditional Access → Policies** and select **New policy**; name it `CA001 - Require MFA for admins`
- [ ] Under **Users**, choose **Select users and groups → Directory roles** and select the administrative roles: Global Administrator, User Administrator, Exchange Administrator, SharePoint Administrator, Security Administrator, Helpdesk Administrator, and Application Administrator
- [ ] Under **Target resources**, choose **All cloud apps**
- [ ] Under **Conditions**, leave everything unconfigured for now (the policy should challenge admins in every context)
- [ ] Under **Grant**, select **Grant access** and check **Require multifactor authentication**; choose **Require all the selected controls** (only one is selected)
- [ ] Before enabling, add an exclusion: under **Users → Exclude**, add your break-glass emergency account (create a cloud-only user `breakglass@<tenant>` first if one does not exist)
- [ ] Set **Enable policy** to **Report-only** and select **Create**
- [ ] Sign in as the test User Administrator account, then check **Protection → Conditional Access → Sign-in logs** (or **Identity → Monitoring & health → Sign-in logs**) and confirm the sign-in shows the policy result "Report-only: Success/Failure" indicating MFA would have been required
- [ ] Open **Conditional Access → What If**, simulate the admin user signing in to the Microsoft 365 portal from a mobile browser, and confirm `CA001` appears in the policies that would apply
- [ ] Return to the policy and switch **Enable policy** to **On**; sign in again as the admin test user and verify you are actually prompted for MFA

### Part 2: Enable SSPR for a pilot group

- [ ] Create a security group named `SG-SSPR-Pilot` and add your test user
- [ ] Browse to **Protection → Password reset → Properties** and set SSPR to **Selected**, choosing `SG-SSPR-Pilot`
- [ ] Under **Authentication methods**, require **2** methods and enable **Mobile app notification**, **Mobile app code**, and **Email**
- [ ] Under **Registration**, check **Require users to register when signing in** and set reconfirmation to **180 days**
- [ ] If your tenant is hybrid, check **On-premises integration** and confirm **Password writeback** shows as available; note in your lab book what component provides writeback in your sync engine
- [ ] Sign in as the test user, complete combined registration at **aka.ms/mfasetup**, then test a reset from the sign-in page using **Can't access your account?** and confirm the new password works for both cloud sign-in and (if hybrid) a domain-joined workstation

### Part 3: Observe and clean up

- [ ] Review the **Audit logs** and **Password reset activity** to see the events your lab generated
- [ ] Leave the CA policy in place in a test tenant (it is a sound baseline), or set it back to report-only if other labs will reuse the tenant

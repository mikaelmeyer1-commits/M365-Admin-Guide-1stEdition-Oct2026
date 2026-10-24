# Chapter 13 — Managing Devices with Microsoft Intune
## Hands-on Lab: Windows management baseline — compliance, update ring, required app

**Goal:** Build a small but complete Windows management baseline: a compliance policy that requires BitLocker and firewall, an update ring, and a required Microsoft Store app deployment.

**Prerequisites:** A test tenant (or a clearly scoped test device group) with Intune licensing, one Windows 11 test device enrolled, and an account holding at least the Intune Administrator role.

### Part 1 — Compliance policy

- [ ] In the Intune admin center, go to **Devices → Compliance → Policies → Create policy**; choose platform *Windows 10 and later* and create a policy named `LAB-Win-Compliance`
- [ ] In **Compliance settings**, under **Device health**, set **Require BitLocker** to *Require* and **Require Secure Boot** to *Require*
- [ ] Under **System security**, set **Firewall** to *Require* and **Antivirus** and **Antispyware** to *Require*
- [ ] Set **Minimum OS version** to the oldest Windows 11 build your lab device runs
- [ ] Click through to **Actions for noncompliance**; keep *Mark device noncompliant* at *Immediately*, then choose **Add action** to add *Send email to end user* on day 0 (select any notification template; if none exists, create one quickly under **Devices → Compliance → Notifications**)
- [ ] On **Assignments**, add your test device group; save the policy

### Part 2 — Update ring

- [ ] Go to **Devices → Windows → Windows updates → Update rings → Create profile**
- [ ] Name it `LAB-WUfB-Pilot`; set **Quality update deferral** to 0 days and **Feature update deferral** to 30 days
- [ ] Set **Automatic update behavior** to *Auto install at maintenance time* and set active hours to 08:00–18:00
- [ ] Set the **deadline for quality updates** to 3 days with a 2-day grace period
- [ ] Assign the ring to the same test group and create the profile

### Part 3 — Deploy a Store app

- [ ] Go to **Apps → Windows → Add** and choose **Microsoft Store app (new)**
- [ ] Search for and select **Company Portal** (publisher: Microsoft Corporation), then accept the defaults
- [ ] On **Assignments**, add the test group under **Required**, then create the app assignment

### Verification

- [ ] On the test device, open **Company Portal → Devices → Check status**; wait several minutes and review check-in results
- [ ] In the admin center, open **Devices → Compliance** and confirm your device reports *Compliant* for `LAB-Win-Compliance` (if it reports noncompliant, open the device record first — the failing setting tells you what to fix, for example enable BitLocker and check status again)
- [ ] Under **Devices → Windows → Configuration** and **Windows updates**, confirm the profile and ring show *Succeeded* for the test device, and under **Apps → Monitor → App install status** confirm Company Portal shows installed

**Cleanup:** Remove the lab assignments or delete the three objects (`LAB-Win-Compliance`, `LAB-WUfB-Pilot`, and the app assignment) if you used a shared tenant.

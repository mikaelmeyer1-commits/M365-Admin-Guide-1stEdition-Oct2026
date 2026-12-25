# Chapter 10 — Microsoft Defender XDR and Defender for Endpoint Operations
## Hands-on Lab: Incident triage, Secure Score progress, and device onboarding

**Scenario:** You are a security analyst at Contoso. A simulated incident has been generated in your test tenant, the CISO wants visible Secure Score progress this week, and a new test device needs onboarding through Intune.

**Prerequisites:** A Microsoft 365 test tenant with Defender for Endpoint Plan 2 and Intune, a Windows 11 test device enrolled (or ready to enroll) in Intune, and the Security Administrator role for portal work.

### Part A: Triage a simulated incident

- [ ] Sign in to **https://security.microsoft.com** and go to **Incidents & alerts → Incidents**
- [ ] Filter the queue to **Severity = High** and **Status = New**; open the most recent incident
- [ ] On the **Attack story** tab, identify the first alert and the assets involved; note the MITRE ATT&CK tactics shown
- [ ] Open the **Evidence** tab and record the verdict and remediation status of each file and process listed
- [ ] Assign the incident to yourself and set **Status = In progress**; add a comment summarizing your initial findings
- [ ] From the affected device's page, start **Run antivirus scan** (full scan) — note that you are *not* isolating the device because this is a lab simulation
- [ ] Resolve the incident with classification **Informational, expected activity — security testing**, and status **Resolved**; add a closing comment

### Part B: Raise Secure Score with two recommended actions

- [ ] In the portal, open **Exposure management → Secure Score → Recommended actions**
- [ ] Sort by **Points to achieve** descending; select a low-user-impact action you can complete in the lab — for example, **Turn on Safe Links for Office 365 Apps and Teams** if not enabled, or **Require MFA for administrative roles** if your lab accounts permit it
- [ ] Implement the action using its linked configuration guidance (for example, enabling the relevant Safe Links policy setting or Conditional Access policy)
- [ ] Return to Secure Score and, for any action you cannot implement in the lab, set its status to **Planned** with a note, observing how the projected score changes
- [ ] After the score recalculates (this can take up to 24 hours; in the lab, simply document it), record the before/after values from the **History** tab for your report

### Part C: Onboard a test device via Intune

- [ ] In the Intune admin center, verify the Defender for Endpoint connector under **Endpoint security → Microsoft Defender for Endpoint** is **On**
- [ ] Create an **Endpoint detection and response** policy (Windows 10 and later) named `MDE Onboarding – Lab`, with client configuration package type **Auto from connector**, assigned to your lab device group
- [ ] Enroll the test device in Intune (or sync an already-enrolled device from **Settings → Accounts → Access work or school → Info → Sync**)
- [ ] In the Defender portal, go to **Assets → Devices**, search for the test device, and confirm **Onboarding status = Onboarded** and **Sensor health = Active**
- [ ] On the device page, review the **Timeline** and confirm events are flowing; review **Discovered vulnerabilities** for its baseline recommendations

**Validation:** The incident is resolved with a documented classification, Secure Score shows a plan with at least one implemented action and a recorded baseline, and the test device appears in inventory as onboarded with active sensor health.

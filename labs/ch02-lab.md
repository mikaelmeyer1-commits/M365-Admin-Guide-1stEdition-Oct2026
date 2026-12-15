# Chapter 2 — Deploying and Managing a Microsoft 365 Tenant
## Hands-on Lab: Add a custom domain and set the release track

**Scenario:** Your organization, Contoso, has created a Microsoft 365 trial tenant as `contoso-ops.onmicrosoft.com`. You own the domain `contoso-lab.example` (use a real domain you control in a training environment) and must bring it into the tenant, configure email DNS, enable DKIM, publish a starter DMARC record, and put the IT team on the early-access track.

**Prerequisites:** Global Administrator access to the tenant, access to the DNS management console for your domain, and one additional test user account.

- [ ] Add the domain in **Settings → Domains** and complete ownership verification using the TXT record method; confirm the domain shows as verified
- [ ] Add the **MX** record pointing to your domain's `.mail.protection.outlook.com` endpoint and the **SPF** record `v=spf1 include:spf.protection.outlook.com -all`
- [ ] In the Defender portal (security.microsoft.com → **Email & collaboration → Policies & rules → Threat policies → Email authentication settings**, **DKIM** tab), select the domain and try to enable signing — the first attempt creates the keys, reports **CnameMissing**, and shows the two CNAME values to publish (also available from `Get-DkimSigningConfig`); publish both CNAME records, wait for propagation, then enable DKIM signing
- [ ] Publish a monitoring DMARC record: `v=DMARC1; p=none; rua=mailto:<an address you monitor>`
- [ ] Assign the custom domain to the test user as their primary SMTP address and UPN suffix (create a new test user with the custom domain if UPN changes complicate the exercise)
- [ ] Send a test email from the test user to an external mailbox you control; inspect the received headers and confirm SPF, DKIM, and DMARC all show **pass**
- [ ] Configure **release preferences**: leave the tenant on Standard release and enroll your administrator/pilot accounts in **Frontier**; note an example Message center post visible to the Frontier audience

**Success criteria:** The domain is verified; the test message headers show `spf=pass`, `dkim=pass`, and `dmarc=pass`; domain health in the admin center reports no required DNS actions (other than records for services you deliberately did not enable); release preferences show the pilot users enrolled in Frontier.

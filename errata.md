# Errata

**Book:** *Microsoft 365 Administration — The Complete Study Guide*, First Edition (December 2026), by Mikaël Meyer, BBA, MSc.

## Status

**The book was published on December 30, 2026** ([Amazon](https://a.co/d/03ukaUcT)), and this errata page is now in function. This page lists corrections to the published text — anything that turns out to be wrong, unclear, or misstated — each verified against Microsoft's official documentation, with the source and the date it was checked.

## Corrections

### December 30, 2026 — three clarifications and one correction from the AB-650 spin-off audits

**1. Chapter 5, Authentication methods policy — SMS and voice retirement dates.** The book states that Microsoft-provided SMS and voice delivery is retired starting February 1, 2027 "for all users except Global Administrators and external users," with July 1, 2027 for Global Administrators and external users. That needs one qualifier: the later July 1, 2027 date applies only while the Global Administrator role is **active**. A user who is merely **eligible** for Global Administrator through Privileged Identity Management (including through a role-assignable group) and has not activated the role is treated as a regular user and follows the **February 1, 2027** date. Source: Microsoft Learn, *FAQ for Microsoft-provided SMS and voice retirement* (https://learn.microsoft.com/en-us/entra/identity/authentication/concept-sms-voice-retirement-faq), checked December 30, 2026.

**2. Chapter 9, Built-in protection policy — scope.** The book states that the Built-in protection preset "applies a baseline level of Safe Links and Safe Attachments protection to all users." More precisely, Built-in protection is assigned to all recipients by default, but it does **not** affect recipients who are included in the **Standard** or **Strict** preset security policies, or in **custom Safe Links or Safe Attachments policies** — those higher-precedence policies govern instead. It also does not apply to recipients explicitly excluded from Built-in protection. Source: Microsoft Learn, *Preset security policies* (https://learn.microsoft.com/en-us/defender-office-365/preset-security-policies), checked December 30, 2026.

**3. Chapter 7, SharePoint and OneDrive for Copilot, and Glossary (SharePoint Advanced Management) — E5 and data access governance reports.** The book states that the data access governance reports require SharePoint Advanced Management capabilities and that "E5 alone does not" satisfy the SAM requirement. That is too broad: administrators with Microsoft 365 E5 licensing **can** access data access governance **activity** reporting (sharing-links and "Everyone except external users" reports, returning up to 10,000 sites, with data collection to enable first), but without snapshot reports or remedial actions, and without the other SharePoint Advanced Management features. E5 alone still satisfies neither the SAM prerequisites nor Restricted Content Discovery, which additionally requires Microsoft 365 Copilot licensing in the organization. Source: Microsoft Learn, *Data access governance reports for SharePoint sites* (https://learn.microsoft.com/en-us/sharepoint/data-access-governance-reports), checked December 30, 2026; the E5 activity-reporting access was documented on that page before this book's publication.

**4. Chapter 16, Managing third-party AI providers — provider name.** The book names "SpaceXSI" as an example of an independent processor for which only a Global Administrator can complete the procedure. Read **SpaceXAI**: that is the provider's name in the Microsoft 365 admin center (**Copilot → Settings → View all → AI providers operating as independent processors**). Source: Microsoft Learn, *Connect to SpaceXAI models (as an independent processor)* (https://learn.microsoft.com/en-us/copilot/implement/connect-to-ai-models), checked December 30, 2026.

Changes that merely overtake the book after publication — a default that moved, a feature that retired, a portal path that changed — are not errata; they are recorded in `CHANGELOG.md`, which already tracks the facts this book's statements were verified against.

## How to report a possible error

If you believe you have found an error, please open an issue in this repository with:

- your **format** — Kindle, Paperback, or Hardcover;
- the **chapter and section** (and page, for print formats);
- what the book says, and a link to the official Microsoft page if you have one.

Confirmed reports are credited in the entry. Nothing is posted here on the strength of a secondary source alone.

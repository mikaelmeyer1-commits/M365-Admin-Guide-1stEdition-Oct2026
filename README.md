# Microsoft 365 Administration — The Complete Study Guide

**First Edition — December 2026**
**Author: Mikaël Meyer, BBA, MSc.**

Welcome to the online companion for *Microsoft 365 Administration — The Complete Study Guide*. This repository is the living extension of the book: the same material, reshaped for the screen, plus a few extras that a printed page can't hold.

> **Buy the book on Amazon:** [https://a.co/d/03ukaUcT](https://a.co/d/03ukaUcT) — Kindle, paperback, and hardcover, published December 30, 2026.

## About the book

Administering Microsoft 365 means holding together a whole family of services — identity, mail, files, meetings, devices, security, and compliance — that share one administrative fabric. This guide was written to teach that job the way it is actually done: concepts first, then procedures in both the admin portals and PowerShell, then practice until the skills stick.

The book is a complete Microsoft 365 administration guide built around the skill domains of the retired **Exam MS-102** (retired November 30, 2026), mapped to the current **Exam AB-650: Administering Microsoft 365 and AI Services** pathway — and it is built to stay useful after exam day, as a desk reference for the tenant, Entra identity, Defender XDR, Purview, Intune, Copilot, and Power Platform work you will do every week.

### What's inside

- **17 in-depth chapters** (Kindle, paperback, and hardcover editions)
- **19 diagrams** that make the architecture and the flows click
- **A hands-on lab in every chapter except the exam-strategy chapter (Chapter 15)**, which teaches the study and verification method instead — with exercises and explained answers
- **160 review questions** with fully explained answer keys
- **3 full mock exams (150 questions)**: two MS-102-style administration mocks plus an **AB-650 mock** weighted to the current exam domains (also in [`mock-exam-ab650.md`](mock-exam-ab650.md) here)
- **A seven-week study plan** that takes you from Chapter 1 to exam day
- **A PowerShell quick reference** (Appendix A), a full glossary, and a full index (paperback pagination)

### A note on the exam

Microsoft retired **Exam MS-102 on November 30, 2026**. The administration skills in this book remain the daily work of Microsoft 365 administrators, and the final chapters map your path forward — including Microsoft's newer **AB-650** exam, *Administering Microsoft 365 and AI Services*, tied to the Microsoft 365 Certified: Microsoft 365 and AI Services Administrator Associate certification (the exam left beta and became generally available in the autumn of 2026 — see [`CHANGELOG.md`](CHANGELOG.md)). AB-650 is a relevant current pathway, not an identical replacement for MS-102 — and this book is candid about that distinction, including a disclosed discrepancy between the domain weightings shown on Microsoft's own study-guide page and exam-details page for the April 28, 2026 outline update. Check both official pages when you plan your preparation.

## What's in this repository

| Path | What it is |
|---|---|
| [`README.md`](README.md) | This page |
| [`errata.md`](errata.md) | Errata — active since publication (December 30, 2026); corrections to the published edition are listed here |
| [`CHANGELOG.md`](CHANGELOG.md) | Facts verified against Microsoft Learn as of December 29, 2026 |
| [`powershell/appendix-a.ps1`](powershell/appendix-a.ps1) | The full Appendix A PowerShell reference as a commented, runnable script |
| [`labs/ch01-lab.md`](labs/ch01-lab.md) … [`labs/ch17-lab.md`](labs/ch17-lab.md) | Each chapter's hands-on lab, reformatted as a checklist you can tick off as you go (the Chapter 15 file explains the exam-strategy exception) |
| [`mock-exam-ab650.md`](mock-exam-ab650.md) | The book's AB-650-weighted mock exam (50 questions, explained key) |
| [`practice-questions.md`](practice-questions.md) | 30 brand-new practice questions (not in the book), with an explained answer key |
| [`scenarios.md`](scenarios.md) | 5 real-world case studies with step-by-step solutions |
| [`LICENSE`](LICENSE) | Copyright and terms of use for this companion material |

## How to use this companion

This companion will be maintained and updated **until one year after publication** of the book, as promised in the front matter.

- **Studying chapter by chapter?** Open the matching file in [`labs/`](labs/) and work the checklist in a trial or developer tenant — never in production. Several procedures in the book (Conditional Access, DLP, retention) can lock users out or delete data if misapplied.
- **Need a command fast?** Search [`powershell/appendix-a.ps1`](powershell/appendix-a.ps1). It keeps the book's exact cmdlets and parameters, organized by the appendix's own sections. Review every command before you run it, and test in a lab tenant first.
- **Testing yourself?** The questions in [`practice-questions.md`](practice-questions.md) are new — they are not the book's 160 review questions or the mock exams — and the answers sit at the end of the file so you can attempt them honestly first.
- **Found something out of date?** Microsoft 365 changes weekly. Check [`CHANGELOG.md`](CHANGELOG.md) (and [`errata.md`](errata.md)) before you rely on a default value, a limit, or a portal path — and treat Microsoft Learn as the final authority, exactly as the book teaches.

## About the author

**Mikaël Meyer, BBA, MSc.** is an IT leader and Microsoft 365 practitioner. He wrote this First Edition (December 2026) from in-depth study of the official Microsoft documentation and the Microsoft Learn certification paths — the same sources working administrators rely on — organized into the structured, step-by-step form he teaches with.

## Legal

*Microsoft 365 Administration — The Complete Study Guide*, First Edition. Copyright © 2026 Mikaël Meyer, BBA, MSc. All rights reserved. This is an independent study guide; it is not affiliated with, sponsored by, endorsed by, or approved by Microsoft Corporation. Microsoft, Microsoft 365, Microsoft Entra, Microsoft Defender, Microsoft Purview, Microsoft Intune, Microsoft Teams, Exchange Online, SharePoint, OneDrive, Windows, Azure, and PowerShell are trademarks of the Microsoft group of companies. See [`LICENSE`](LICENSE) for the full terms covering this repository.

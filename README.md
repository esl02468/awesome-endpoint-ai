# awesome-endpoint-ai

**Learn Intune, Autopilot, SCCM/MECM app packaging, Windows patching and PowerShell, with an AI assistant as your tutor.**
Free, open, and written by a working endpoint engineer. 20 topic pages, 6 checklists, 30 prompts, a glossary and a 30-day plan.

[![License: MIT + CC BY 4.0](https://img.shields.io/badge/license-MIT_%2B_CC_BY_4.0-blue?style=flat-square)](LICENSE)
[![Topics](https://img.shields.io/badge/topic_pages-20-0078D4?style=flat-square)](topics/README.md)
[![Checklists](https://img.shields.io/badge/checklists-6-0078D4?style=flat-square)](checklists/README.md)
[![Prompts](https://img.shields.io/badge/AI_prompts-30-0078D4?style=flat-square)](prompts/prompts.md)

**[Learning map](learning-map/README.md)** · **[30-day plan](learning-map/30-day-plan.md)** · **[Topics](topics/README.md)** · **[Checklists](checklists/README.md)** · **[Prompts](prompts/prompts.md)** · **[Glossary](glossary.md)**

---

## What is this?

A free course-in-a-repo for endpoint admins. Every topic page has the same six parts, so you always know where to look:

1. **The problem** as you would see it in a ticket
2. **Why it happens**
3. **Fix steps** in the order that wastes the least time
4. **A PowerShell snippet** that is read-only or guarded by `-WhatIf`
5. **How it fails** (the traps that bite people)
6. **An official Microsoft docs link** so you can verify everything

Your AI assistant (Claude, ChatGPT, Copilot, Grok, anything that can read a repo or a pasted file) acts as the tutor. [`CLAUDE.md`](CLAUDE.md) and [`AGENTS.md`](AGENTS.md) tell it how to teach, quiz you, and stay safe on real devices.

> [!IMPORTANT]
> Use a lab or pilot group first. Nothing here is a substitute for Microsoft's documentation or your own change process. Read the [disclaimer](DISCLAIMER.md).

## Start here: pick your path

| I am... | Start with | Then |
|---|---|---|
| New to Intune | [A device stopped checking in to Intune](topics/01-intune-device-not-syncing.md) | [Stage 1 of the learning map](learning-map/README.md#stage-1---intune-foundations) |
| Rolling out Autopilot | [Getting a device into Autopilot: the hardware hash](topics/05-autopilot-hardware-hash.md) | [Autopilot pre-flight checklist](checklists/autopilot-preflight.md) |
| Coming from SCCM | [SCCM/MECM: applications, deployment types and detection methods](topics/11-sccm-application-model.md) | [Co-management: who owns which workload](topics/13-comanagement-workloads.md) |
| Owning patching | [Windows Update rings in Intune without a surprise reboot](topics/14-intune-update-rings.md) | [Patching runbook](checklists/patching-runbook.md) |
| Packaging apps | [Packaging a classic installer as an Intune Win32 app](topics/09-win32-packaging-basics.md) | [Win32 app release checklist](checklists/win32-app-release.md) |
| Writing scripts for devices | [Writing PowerShell you can safely run on real devices](topics/18-powershell-safe-scripting.md) | [Intune Remediations: detect, then fix, then prove](topics/19-powershell-remediations.md) |
| Want the whole thing in order | [30-day plan](learning-map/30-day-plan.md) | one hour a day |

## The learning map

```mermaid
flowchart LR
    S0[Stage 0<br/>Orientation] --> S1[Stage 1<br/>Intune foundations]
    S1 --> S2[Stage 2<br/>Autopilot]
    S1 --> S3[Stage 3<br/>Packaging, SCCM,<br/>co-management]
    S2 --> S4[Stage 4<br/>Patching]
    S3 --> S4
    S4 --> S5[Stage 5<br/>PowerShell and<br/>automation]
    S5 --> S6[Stage 6<br/>Run it for real]
```

| Stage | What you can do after it | Topics |
|---|---|---|
| 0. Orientation | Explain how MDM check-in works; have a lab and a tutor ready | [glossary](glossary.md), [AI safety](checklists/ai-assistant-safety.md) |
| 1. Intune foundations | Prove a device is checking in; read IME logs; trace assignments; find the failing compliance rule | 01-04 |
| 2. Autopilot | Register a device, assign a profile, pre-check the network, read an ESP failure | 05-08 |
| 3. Packaging, SCCM, co-management | Package a Win32 app with honest detection; triage an SCCM client; plan workload moves | 09-13 |
| 4. Patching | Design update rings; troubleshoot a stuck device; follow the SCCM patch chain | 14-16 |
| 5. PowerShell and automation | Query Graph read-only; write `-WhatIf` safe scripts; build a Remediation; check Mac enrollment | 17-20 |
| 6. Run it for real | Use the checklists in production, with a change record and a rollback | [checklists](checklists/README.md) |

Full detail with checkpoints: **[learning-map/README.md](learning-map/README.md)**. One hour a day: **[30-day plan](learning-map/30-day-plan.md)**.

## All 20 topics

| # | Topic | Level |
|---|---|---|
| 01 | [A device stopped checking in to Intune](topics/01-intune-device-not-syncing.md) | Beginner |
| 02 | [Win32 app or script failed with no clear error](topics/02-intune-win32-app-failed-no-error.md) | Beginner |
| 03 | [A policy shows Assigned but the setting is not on the device](topics/03-intune-policy-not-applying.md) | Beginner |
| 04 | [Devices show Not compliant and nobody knows why](topics/04-intune-compliance-not-compliant.md) | Beginner |
| 05 | [Getting a device into Autopilot: the hardware hash](topics/05-autopilot-hardware-hash.md) | Beginner |
| 06 | [Autopilot profile not assigned to a registered device](topics/06-autopilot-profile-and-group-tags.md) | Intermediate |
| 07 | [Autopilot pre-checks: network, time, TPM and firmware](topics/07-autopilot-prerequisites-network-tpm.md) | Beginner |
| 08 | [Autopilot hangs or times out on the Enrollment Status Page](topics/08-autopilot-esp-timeout.md) | Intermediate |
| 09 | [Packaging a classic installer as an Intune Win32 app](topics/09-win32-packaging-basics.md) | Beginner |
| 10 | [Detection rules that tell the truth](topics/10-win32-detection-rules.md) | Intermediate |
| 11 | [SCCM/MECM: applications, deployment types and detection methods](topics/11-sccm-application-model.md) | Intermediate |
| 12 | [SCCM client not reporting or not getting policy](topics/12-sccm-client-health.md) | Intermediate |
| 13 | [Co-management: who owns which workload](topics/13-comanagement-workloads.md) | Intermediate |
| 14 | [Windows Update rings in Intune without a surprise reboot](topics/14-intune-update-rings.md) | Intermediate |
| 15 | [A Windows device will not install updates](topics/15-windows-update-troubleshooting.md) | Intermediate |
| 16 | [SCCM software updates: sync, ADRs and deployments](topics/16-sccm-software-update-sync.md) | Advanced |
| 17 | [PowerShell + Microsoft Graph: your first Intune report](topics/17-powershell-graph-reporting.md) | Beginner |
| 18 | [Writing PowerShell you can safely run on real devices](topics/18-powershell-safe-scripting.md) | Intermediate |
| 19 | [Intune Remediations: detect, then fix, then prove](topics/19-powershell-remediations.md) | Advanced |
| 20 | [Macs: is it enrolled, and in which MDM?](topics/20-macos-intune-and-jamf-enrollment.md) | Intermediate |

## How to use it with an AI tutor

1. Open this repo in your AI tool (or paste a topic page into a chat).
2. Say: *"Act as my Intune tutor using `CLAUDE.md`. I am a [beginner/intermediate] admin. Start with topic 01."*
3. The tutor teaches at your level, asks you a question after each step, and gives read-only commands first.
4. Use the [prompt library](prompts/prompts.md) for specific jobs: log reading, script review, runbook drafting, quizzes.

Rules that keep you safe, short version:

- **Never paste secrets, tenant IDs, user names or device names** into an AI. [Checklist](checklists/ai-assistant-safety.md).
- **Read-only first.** Preview with `-WhatIf`. Pilot group before production.
- **Verify** every command against the Microsoft Learn link on the page.

## Free resources beyond this repo

- [ericbuilds.xyz/fixes](https://ericbuilds.xyz/fixes/): a free list of common Intune, Autopilot, SCCM, Jamf and PowerShell checks. Paste [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt) into your AI as extra context.
- [Free Health Check Lite](https://ericbuilds.xyz/kits/free-health-check-lite/): a free read-only Intune snapshot (Graph GET only, local CSV and Markdown output).
- [Writing](https://ericbuilds.xyz/writing/) and the [Endpoint Brief](https://ericbuilds.xyz/endpoint-brief.html) newsletter.

## Want ready-made versions?

Everything above is free and complete. If you would rather start from tested templates than build your own, I sell a few small self-serve kits. They are optional.
See **[KITS.md](KITS.md)** for what exists and which topic each one relates to. Some are marked *early access*, which means exactly that; read each product page before you buy.

## About

I'm Eric Liu, a senior endpoint engineer with 20+ years in Intune, Autopilot, SCCM/MECM, Jamf and PowerShell (MCSE). I built this because the same twenty problems keep showing up, and the answers are scattered. More at [ericbuilds.xyz](https://ericbuilds.xyz/).

## Contributing

Found a mistake, a dead link or a better check? Open an issue or a PR. Rules are in [CONTRIBUTING.md](CONTRIBUTING.md): cite a Microsoft source, include a *How it fails* note, keep snippets read-only or `-WhatIf` by default, no affiliate links, no secrets.

## License

- **Code** (PowerShell snippets, scripts, CI): [MIT](LICENSE-MIT).
- **Written content** (Markdown pages, checklists, prompts, glossary): [CC BY 4.0](LICENSE-CC-BY-4.0.txt). Reuse it, adapt it, credit "Eric Liu / awesome-endpoint-ai" and say what you changed.

Not affiliated with or endorsed by Microsoft, Jamf or any vendor named here. All product names are trademarks of their owners.

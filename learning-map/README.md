# Learning map

Six stages plus an orientation. Each ends with a **checkpoint**: if you can do it without looking, move on. If not, redo the topic. Stages 2 and 3 can run in parallel if you already know one of them.

Time estimates assume one focused hour a day. See the [30-day plan](30-day-plan.md).

## Stage 0 - Orientation

**Goal:** Understand how the pieces fit and set up a place where mistakes are cheap.

**Do:**

- Read the [glossary](../glossary.md) once, fast.
- Set up a lab tenant or a pilot group with a few test devices or VMs. Never learn on production.
- Install the tools: PowerShell 7, the Microsoft Graph PowerShell SDK, and a log viewer such as CMTrace.
- Set up your AI tutor with [CLAUDE.md](../CLAUDE.md) and read the [AI safety checklist](../checklists/ai-assistant-safety.md).

**Checkpoint:** You can explain, in your own words: what MDM is, why a device must *check in*, and the difference between a user group and a device group.

## Stage 1 - Intune foundations

**Goal:** Know whether a device is healthy before you debug a policy.

**Read:**

- [A device stopped checking in to Intune](../topics/01-intune-device-not-syncing.md)
- [Win32 app or script failed with no clear error](../topics/02-intune-win32-app-failed-no-error.md)
- [A policy shows Assigned but the setting is not on the device](../topics/03-intune-policy-not-applying.md)
- [Devices show Not compliant and nobody knows why](../topics/04-intune-compliance-not-compliant.md)

**Checkpoint:** You can show a colleague three things on a real device: it is enrolled, it is checking in, and why one specific policy is or is not applied.

## Stage 2 - Autopilot

**Goal:** Get a new device from box to usable without touching it.

**Read:**

- [Getting a device into Autopilot: the hardware hash](../topics/05-autopilot-hardware-hash.md)
- [Autopilot profile not assigned to a registered device](../topics/06-autopilot-profile-and-group-tags.md)
- [Autopilot pre-checks: network, time, TPM and firmware](../topics/07-autopilot-prerequisites-network-tpm.md)
- [Autopilot hangs or times out on the Enrollment Status Page](../topics/08-autopilot-esp-timeout.md)

**Checkpoint:** You can register a device, explain how it gets a profile, run the network and TPM pre-checks, and say which log you would read on an ESP failure.

## Stage 3 - App packaging, SCCM and co-management

**Goal:** Ship software with detection you trust, and understand the old world while moving to the new one.

**Read:**

- [Packaging a classic installer as an Intune Win32 app](../topics/09-win32-packaging-basics.md)
- [Detection rules that tell the truth](../topics/10-win32-detection-rules.md)
- [SCCM/MECM: applications, deployment types and detection methods](../topics/11-sccm-application-model.md)
- [SCCM client not reporting or not getting policy](../topics/12-sccm-client-health.md)
- [Co-management: who owns which workload](../topics/13-comanagement-workloads.md)

**Checkpoint:** You can package an app, write a detection rule that survives an upgrade, triage an SCCM client, and write a co-management workload table.

## Stage 4 - Windows patching

**Goal:** Patch on a schedule without surprising anyone.

**Read:**

- [Windows Update rings in Intune without a surprise reboot](../topics/14-intune-update-rings.md)
- [A Windows device will not install updates](../topics/15-windows-update-troubleshooting.md)
- [SCCM software updates: sync, ADRs and deployments](../topics/16-sccm-software-update-sync.md)

**Checkpoint:** You can describe your update rings on one page and explain why a given device did not patch.

## Stage 5 - PowerShell and automation

**Goal:** Automate the checks you keep repeating, safely.

**Read:**

- [PowerShell + Microsoft Graph: your first Intune report](../topics/17-powershell-graph-reporting.md)
- [Writing PowerShell you can safely run on real devices](../topics/18-powershell-safe-scripting.md)
- [Intune Remediations: detect, then fix, then prove](../topics/19-powershell-remediations.md)
- [Macs: is it enrolled, and in which MDM?](../topics/20-macos-intune-and-jamf-enrollment.md)

**Checkpoint:** You can write a function that supports `-WhatIf`, query Graph with a read-only scope, and write a detection and remediation pair with honest exit codes.

## Stage 6 - Run it for real

**Goal:** Turn knowledge into a repeatable process.

**Do:**

- Run the [Autopilot pre-flight](../checklists/autopilot-preflight.md) on a real pilot.
- Run the [patching runbook](../checklists/patching-runbook.md) for one patch cycle.
- Use the [change checklist](../checklists/intune-change-checklist.md) for your next policy change.
- Do a [weekly health review](../checklists/weekly-endpoint-health.md) for four weeks and track what you find.

**Checkpoint:** You have a written runbook for each process, one rollback you have actually tested, and a short list of problems you now catch before users do.

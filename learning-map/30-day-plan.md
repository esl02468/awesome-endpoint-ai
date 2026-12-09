# 30-day plan

One hour a day. Each day has **one thing to read** and **one thing to do**. Skip a day and pick up where you left off; nothing here is a streak.

Use your AI tutor for the 'do' step: ask it to check your work, quiz you, or play the user.

| Day | Read | Do |
|---|---|---|
| 1 | Set up a lab or pilot group and install PowerShell 7, the Graph SDK and a log viewer. | Sign in to Graph with a read-only scope and list your devices. |
| 2 | [Read the glossary and the AI safety checklist. Set up your AI tutor with CLAUDE.md.](../glossary.md) | Ask the tutor to quiz you on 5 terms. |
| 3 | [A device stopped checking in to Intune](../topics/01-intune-device-not-syncing.md) | Find one device in your lab with the oldest last check-in. |
| 4 | [Win32 app or script failed with no clear error](../topics/02-intune-win32-app-failed-no-error.md) | Find the AppWorkload log on a device and locate one app ID. |
| 5 | [A policy shows Assigned but the setting is not on the device](../topics/03-intune-policy-not-applying.md) | Write down the include, exclude and filter for one profile. |
| 6 | [Devices show Not compliant and nobody knows why](../topics/04-intune-compliance-not-compliant.md) | List the failing settings for one non-compliant device. |
| 7 | Week 1 review | Redo the weakest topic. Ask the tutor for a 10-question quiz. |
| 8 | [Getting a device into Autopilot: the hardware hash](../topics/05-autopilot-hardware-hash.md) | Read the hash from a lab VM and preview the CSV with -WhatIf. |
| 9 | [Autopilot profile not assigned to a registered device](../topics/06-autopilot-profile-and-group-tags.md) | Draw your tag > group > profile table. |
| 10 | [Autopilot pre-checks: network, time, TPM and firmware](../topics/07-autopilot-prerequisites-network-tpm.md) | Run the pre-flight snippet on two networks. |
| 11 | [Autopilot hangs or times out on the Enrollment Status Page](../topics/08-autopilot-esp-timeout.md) | Read the Autopilot event log on a lab device. |
| 12 | [Run the Autopilot pre-flight checklist end to end in the lab](../checklists/autopilot-preflight.md) | Note every step that was unclear. |
| 13 | [Packaging a classic installer as an Intune Win32 app](../topics/09-win32-packaging-basics.md) | Package one small app. Do not assign it yet. |
| 14 | Week 2 review | Ask the tutor to role-play a user whose Autopilot build failed. |
| 15 | [Detection rules that tell the truth](../topics/10-win32-detection-rules.md) | Write a version-based detection script and test 3 cases. |
| 16 | [Release the packaged app to a pilot group](../checklists/win32-app-release.md) | Follow the Win32 release checklist. |
| 17 | [SCCM/MECM: applications, deployment types and detection methods](../topics/11-sccm-application-model.md) | Read AppEnforce.log for one deployment. |
| 18 | [SCCM client not reporting or not getting policy](../topics/12-sccm-client-health.md) | Run the client state snippet on a client. |
| 19 | [Co-management: who owns which workload](../topics/13-comanagement-workloads.md) | Write the workload ownership table for your environment. |
| 20 | [Windows Update rings in Intune without a surprise reboot](../topics/14-intune-update-rings.md) | Sketch four rings with deferrals and deadlines. |
| 21 | Week 3 review | Explain detection rules to the tutor as if teaching a colleague. |
| 22 | [A Windows device will not install updates](../topics/15-windows-update-troubleshooting.md) | Run the update health snippet on a lab device. |
| 23 | [SCCM software updates: sync, ADRs and deployments](../topics/16-sccm-software-update-sync.md) | Draw the patch chain and mark where each log lives. |
| 24 | [PowerShell + Microsoft Graph: your first Intune report](../topics/17-powershell-graph-reporting.md) | Produce your first device inventory (preview the CSV with -WhatIf). |
| 25 | [Writing PowerShell you can safely run on real devices](../topics/18-powershell-safe-scripting.md) | Add SupportsShouldProcess to one of your own scripts. |
| 26 | [Intune Remediations: detect, then fix, then prove](../topics/19-powershell-remediations.md) | Write a detect and remediate pair for one problem. Test in a VM. |
| 27 | [Macs: is it enrolled, and in which MDM?](../topics/20-macos-intune-and-jamf-enrollment.md) | Build a table of Mac enrollment states in your fleet. |
| 28 | [Run the patching runbook for a lab cycle](../checklists/patching-runbook.md) | Record what the runbook missed. |
| 29 | Capstone: write your own runbook for your top recurring ticket | Use the prompts file. Have the tutor critique it. |
| 30 | Retrospective | List what you can do now that you could not 30 days ago. Pick the next three things to learn. |

## After day 30

- Keep the weekly health review going.
- Turn each recurring ticket into a topic-style note: problem, why, fix steps, snippet, how it fails, doc link.
- Contribute a page back. See [CONTRIBUTING](../CONTRIBUTING.md).

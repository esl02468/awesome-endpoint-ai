# 20. Macs: is it enrolled, and in which MDM?

> Know which MDM owns the Mac before you touch a profile.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 5: PowerShell and automation | Intermediate | macOS / Intune / Jamf | about 35 min |

## The problem

A Mac is not getting a profile or app. It might be enrolled in Jamf, in Intune, in both, or in neither.

## Why it happens

A Mac can have one MDM enrollment. If it is in Jamf Pro it does not take Intune MDM policy, and the reverse. Misrouted devices, user-initiated enrollment and a missing Automated Device Enrollment (ADE) assignment are the usual causes. You need to see the current enrollment before changing anything.

## Fix steps

1. Check the device's enrollment type: ADE, user-initiated, or none. On the Mac: `profiles status -type enrollment`.
2. Check which MDM server the Mac talks to by reading the installed management profile in System Settings > Privacy & Security > Profiles.
3. For Jamf, confirm connectivity with `jamf checkJSSConnection` and read `/var/log/jamf.log`.
4. For Intune, confirm the Mac appears under **Devices > macOS** and note its *Last check-in*.
5. Decide the right owner. Moving a Mac between MDMs needs a planned unenroll and re-enroll.
6. Keep a list of which Macs belong to which MDM so you do not guess.

## PowerShell snippet

**List macOS devices that Intune knows about (read-only; run in PowerShell on any OS)**

```powershell
Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.Read.All' -NoWelcome

Get-MgDeviceManagementManagedDevice -Filter "operatingSystem eq 'macOS'" -All |
    Select-Object DeviceName, UserPrincipalName, OsVersion, ManagementAgent, ComplianceState, LastSyncDateTime |
    Sort-Object LastSyncDateTime | Format-Table -AutoSize
```

**On the Mac itself, read-only checks (shell, not PowerShell)**

```bash
# Run in Terminal. These only read state.
profiles status -type enrollment
sudo profiles list -type configuration | head -40
jamf checkJSSConnection 2>/dev/null || echo 'jamf binary not installed'
```

**Safe by default:** Everything is read-only. Do not run enrollment or removal commands as part of triage.

## How it fails

- Assuming a Mac that is missing from Intune is broken, when it is enrolled in Jamf.
- Removing the management profile to "fix" it, which also removes configuration and apps.
- `profiles` output requires admin rights and the format changes between macOS versions.
- The second code block is shell, not PowerShell. The snippet checker in this repo only parses PowerShell blocks.

## Official Microsoft docs

- [Enroll macOS devices in Intune](https://learn.microsoft.com/en-us/intune/intune-service/enrollment/macos-enroll)
- [Jamf Pro documentation](https://learn.jamf.com/)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune & Autopilot Health Check (Self-serve)](https://ericbuilds.xyz/kits/health-check/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=macos-intune-and-jamf-enrollment). A read-only PowerShell check of Intune enrollment, Autopilot, compliance and updates. It writes an HTML report and changes nothing. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
I manage a mixed fleet with Jamf and Intune. Help me build a table of Mac enrollment states, the
command that proves each, and the safest way to move one Mac from one MDM to the other. Warn me
where data or profiles could be lost.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[A device stopped checking in to Intune](01-intune-device-not-syncing.md) | [PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md) | [A policy shows Assigned but the setting is not on the device](03-intune-policy-not-applying.md)

---

[Previous: Intune Remediations: detect, then fix, then prove](19-powershell-remediations.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

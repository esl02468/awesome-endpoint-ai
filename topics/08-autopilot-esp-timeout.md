# 08. Autopilot hangs or times out on the Enrollment Status Page

> The ESP waits for everything you told it to wait for.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 2: Autopilot | Intermediate | Autopilot / Windows | about 45 min |

## The problem

Autopilot sits on *Identifying* or *Installing apps* and then fails with a timeout. Users have a half-built laptop and a deadline.

## Why it happens

The Enrollment Status Page blocks the user until the apps and policies it tracks are done, or until the timeout expires. Too many required apps, a big or slow download, an app that fails detection, an unexpected reboot, or a script that never exits will all eat the timeout. The error message is generic. The tracking data is not.

## Fix steps

1. Collect the facts: device model, network type, which phase failed (device or account), and the exact time.
2. Reproduce on a pilot device if possible. Press Shift+F10 at OOBE to open a command prompt only if your process allows it.
3. Read the Autopilot and device-management event logs (snippet below).
4. Inspect the ESP tracking data in the registry to see which app or policy is still *InProgress* or failed.
5. Cut the blocking list. Make only *required* apps block, and move the rest to *available* or non-blocking.
6. Fix the failing item (usually an app install or detection), then retest on a clean device.

## PowerShell snippet

**Read recent Autopilot and MDM events plus ESP tracking keys (read-only)**

```powershell
# Run in an elevated PowerShell on the affected device.
$logs = 'Microsoft-Windows-ModernDeployment-Diagnostics-Provider/Autopilot',
        'Microsoft-Windows-DeviceManagement-Enterprise-Diagnostics-Provider/Admin'

foreach ($log in $logs) {
    "=== $log"
    Get-WinEvent -LogName $log -MaxEvents 30 -ErrorAction SilentlyContinue |
        Select-Object TimeCreated, Id, LevelDisplayName, @{n='Message';e={ ($_.Message -split "`n")[0] }} |
        Format-Table -AutoSize -Wrap
}

$esp = 'HKLM:\SOFTWARE\Microsoft\Windows\Autopilot\EnrollmentStatusTracking'
if (Test-Path $esp) {
    Get-ChildItem -Path $esp -Recurse -ErrorAction SilentlyContinue |
        Select-Object Name | Format-Table -AutoSize
}
else {
    'No ESP tracking key found on this device.'
}
```

**Safe by default:** Only reads event logs and registry keys. To collect a diagnostics bundle, Microsoft ships `mdmdiagnosticstool.exe`. It writes a CAB, so run it deliberately and store the file safely.

## How it fails

- Timeouts extend, but the underlying slow download remains. Raising the timeout alone is a bandage.
- An app that installs fine but fails detection will hold ESP until it times out.
- Reboots caused by app installs can restart ESP phases and confuse the user.
- Different results on Wi-Fi vs Ethernet or on VPN-first setups. Test on the network your users have.

## Official Microsoft docs

- [Enrollment Status Page](https://learn.microsoft.com/en-us/autopilot/enrollment-status)
- [Troubleshoot Autopilot ESP](https://learn.microsoft.com/en-us/troubleshoot/mem/intune/device-enrollment/understand-troubleshoot-esp)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Windows Autopilot ESP Failure Runbook](https://ericbuilds.xyz/kits/autopilot-esp-failure-runbook/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=autopilot-esp-timeout). A 7-page method for diagnosing Enrollment Status Page timeouts and hangs: logs, registry tracking data, app failures, reboots and a ticket template. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Autopilot fails on the Enrollment Status Page. I will paste the event log lines and the ESP tracking
key names. Identify which app or policy was blocking, say how sure you are, and give me one change
to test on a single pilot device.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Autopilot pre-checks: network, time, TPM and firmware](07-autopilot-prerequisites-network-tpm.md) | [Detection rules that tell the truth](10-win32-detection-rules.md) | [Autopilot profile not assigned to a registered device](06-autopilot-profile-and-group-tags.md)

---

[Previous: Autopilot pre-checks: network, time, TPM and firmware](07-autopilot-prerequisites-network-tpm.md) | [Next: Packaging a classic installer as an Intune Win32 app](09-win32-packaging-basics.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

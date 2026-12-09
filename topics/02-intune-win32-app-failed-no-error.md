# 02. Win32 app or script failed with no clear error

> The portal says *Failed*. The device log says why.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 1: Intune foundations | Beginner | Intune / Windows | about 30 min |

## The problem

A Win32 app, PowerShell script or remediation shows *Failed* or *Not applicable* in Intune with a vague error code. Nobody can tell whether the installer broke, the detection rule is wrong, or the app never ran.

## Why it happens

On the device, the **Intune Management Extension (IME)** does the real work for Win32 apps and scripts. It writes detailed logs locally. The portal only shows a short summary of what the extension reported back. The detail you need is almost always in the local logs.

## Fix steps

1. Find the device and the app's *Device install status* in the portal. Write down the time of the failure and the error code.
2. On the device, check the IME service is running (`IntuneManagementExtension`).
3. Open the log folder `C:\ProgramData\Microsoft\IntuneManagementExtension\Logs` and sort by time. Use CMTrace or any log viewer that handles long lines.
4. Win32 app detail: `AppWorkload.log` (newer builds) and `IntuneManagementExtension.log` (older ones). Scripts: `AgentExecutor.log`.
5. Find the app's ID (a GUID) in the portal URL, then search the log for it. Read the lines around it: download, hash check, install command, exit code, detection result.
6. Decide which stage failed: *download*, *install*, or *detection*. Each has a different fix (see the next topics).

## PowerShell snippet

**Show recent IME logs and pull error lines (read-only)**

```powershell
$logDir = Join-Path $env:ProgramData 'Microsoft\IntuneManagementExtension\Logs'

Get-Service -Name IntuneManagementExtension -ErrorAction SilentlyContinue |
    Select-Object Name, Status, StartType

Get-ChildItem -Path $logDir -Filter '*.log' -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 10 Name, LastWriteTime, @{n='KB';e={[int]($_.Length/1KB)}}

# Last 25 lines that look like trouble in the app workload logs
Select-String -Path (Join-Path $logDir 'AppWorkload*.log') -Pattern 'error|failed|exit code|0x8' -ErrorAction SilentlyContinue |
    Select-Object -Last 25 Filename, LineNumber, Line | Format-List
```

**Safe by default:** Everything here only reads files and service state.

## How it fails

- Logs roll over. A failure from last week may be gone, so grab them early.
- Searching only the main log misses the app detail that now lives in `AppWorkload.log`.
- An exit code of 0 with a failed *detection* looks like an install failure. Read the detection lines before reinstalling.
- Running the install command yourself as an admin is not the same as running it as SYSTEM. Test with the same context.

## Official Microsoft docs

- [Intune Management Extension](https://learn.microsoft.com/en-us/intune/intune-service/apps/intune-management-extension)
- [Troubleshoot Win32 app installations](https://learn.microsoft.com/en-us/troubleshoot/mem/intune/app-management/develop-deliver-working-win32-app-via-intune)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Win32 App Packaging Kit (early access)](https://ericbuilds.xyz/kits/intune-win32-packaging-kit/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=intune-win32-app-failed-no-error). Runbook, detection and requirement templates, install wrappers and an Excel tracker for packaging classic .exe/.msi apps as Intune Win32 apps. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Here are log lines from the Intune Management Extension (paste below, remove usernames and tenant
names first). Tell me which stage failed (download, install or detection), which lines prove it, and
the next read-only check.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Packaging a classic installer as an Intune Win32 app](09-win32-packaging-basics.md) | [Detection rules that tell the truth](10-win32-detection-rules.md) | [Intune Remediations: detect, then fix, then prove](19-powershell-remediations.md)

---

[Previous: A device stopped checking in to Intune](01-intune-device-not-syncing.md) | [Next: A policy shows Assigned but the setting is not on the device](03-intune-policy-not-applying.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

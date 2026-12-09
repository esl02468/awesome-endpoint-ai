# 15. A Windows device will not install updates

> Find out whether it is policy, disk, reboot, servicing stack or source.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 4: Windows patching | Intermediate | Windows | about 40 min |

## The problem

A device is stuck on an old cumulative update, or Windows Update says *Pending install* for days. Reports show it as out of date.

## Why it happens

Update installation depends on the update source (Windows Update, WSUS, Intune), enough disk space, services running, no pending reboot, a healthy component store, and no conflicting policy. One of these usually shows in the local update client log or event log.

## Fix steps

1. Check the basics: disk space, a pending reboot, and the three services.
2. Look at the Windows Update client event log for the last errors and their codes.
3. Confirm which source the device uses (policy values in the registry or Intune report).
4. Read the generated Windows Update log if you need detail.
5. Fix the one cause you can prove: free space, reboot, correct the policy, repair the component store with a documented tool.
6. Re-scan and confirm the update installs. Record the cause for the pattern list.

## PowerShell snippet

**Collect update health facts (read-only)**

```powershell
# Run on the device.
Get-PSDrive -Name C | Select-Object @{n='FreeGB';e={[math]::Round($_.Free/1GB,1)}}

$rebootKeys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired',
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending'
)
'Pending reboot flag: ' + (($rebootKeys | Where-Object { Test-Path -LiteralPath $_ }).Count -gt 0)

Get-Service -Name wuauserv, bits, UsoSvc -ErrorAction SilentlyContinue |
    Select-Object Name, Status, StartType

Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 5 HotFixID, InstalledOn

Get-WinEvent -LogName 'Microsoft-Windows-WindowsUpdateClient/Operational' -MaxEvents 15 -ErrorAction SilentlyContinue |
    Select-Object TimeCreated, Id, @{n='Message';e={ ($_.Message -split "`n")[0] }} | Format-Table -Wrap
```

**Safe by default:** Read-only. `Get-WindowsUpdateLog` is also safe but writes a log file, so run it on purpose and give it a path.

## How it fails

- `Get-HotFix` misses some update types, so a missing entry is not proof.
- Stopping and clearing the SoftwareDistribution folder is a common recipe. It can help, but only do it with a reason and a rollback.
- A device that is on a metered or restricted network may never download.
- Policy pointing at an old WSUS server that no longer exists blocks everything silently.

## Official Microsoft docs

- [Windows Update troubleshooting](https://learn.microsoft.com/en-us/troubleshoot/windows-client/installing-updates-features-roles/windows-update-issues-troubleshooting)
- [Get-WindowsUpdateLog](https://learn.microsoft.com/en-us/powershell/module/windowsupdate/get-windowsupdatelog)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Windows Update Rings and Autopatch Plan Kit (early access)](https://ericbuilds.xyz/kits/intune-update-rings-autopatch-plan/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=windows-update-troubleshooting). Decision guide, ring-settings runbook, Autopatch group plan and an Excel workbook for designing update rings. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
A Windows device is stuck on an old cumulative update. I will paste the output from the update
health script. Give me the most likely cause, the evidence for it, the one change to try, and what
to check afterwards. Do not suggest deleting anything without explaining the risk.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md) | [SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md) | [Writing PowerShell you can safely run on real devices](18-powershell-safe-scripting.md)

---

[Previous: Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md) | [Next: SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

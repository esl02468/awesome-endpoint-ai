# 14. Windows Update rings in Intune without a surprise reboot

> Rings are a rollout plan. Treat them like one.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 4: Windows patching | Intermediate | Intune / Windows | about 40 min |

## The problem

Updates hit everyone at once, devices reboot during meetings, or some devices never update because two policies disagree.

## Why it happens

Update rings control deferral, deadlines, grace periods and restart behaviour. A single ring for everyone has no safety net. Rings that overlap, or that coexist with Autopatch groups or WSUS settings, create conflicting values on the device.

## Fix steps

1. Define 3 or 4 audiences: *test*, *early*, *broad*, *critical* (devices that need extra care).
2. For each, choose quality-update deferral, feature-update handling, deadline and grace period.
3. Assign each ring to exactly one group and make sure groups do not overlap.
4. Pilot with a small group and review the update compliance report after a patch cycle.
5. Decide the restart policy for users. Deadlines force restarts, so tell users when they will happen.
6. Review monthly: remove devices that are off the network and adjust deferrals based on what you saw.

## PowerShell snippet

**List update rings and their key values (read-only)**

```powershell
Connect-MgGraph -Scopes 'DeviceManagementConfiguration.Read.All' -NoWelcome

Get-MgDeviceManagementDeviceConfiguration -All |
    Where-Object { $_.AdditionalProperties['@odata.type'] -eq '#microsoft.graph.windowsUpdateForBusinessConfiguration' } |
    ForEach-Object {
        [pscustomobject]@{
            Ring             = $_.DisplayName
            QualityDeferral  = $_.AdditionalProperties['qualityUpdatesDeferralPeriodInDays']
            FeatureDeferral  = $_.AdditionalProperties['featureUpdatesDeferralPeriodInDays']
            QualityDeadline  = $_.AdditionalProperties['deadlineForQualityUpdatesInDays']
            GracePeriod      = $_.AdditionalProperties['deadlineGracePeriodInDays']
        }
    } | Format-Table -AutoSize
```

**See what update policy the device itself received (read-only, on a device)**

```powershell
$key = 'HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\Update'
if (Test-Path -LiteralPath $key) {
    Get-ItemProperty -Path $key | Select-Object * -ExcludeProperty PS* | Format-List
}
else {
    'No MDM update policy found on this device.'
}
```

**Safe by default:** Both snippets only read.

## How it fails

- Overlapping rings produce a *Conflict* status and an unpredictable setting.
- A short deadline with no grace period restarts people in the middle of work.
- WSUS or GPO settings left on the device override or fight the Intune ring.
- Devices that are rarely online miss the whole window and then update all at once.

## Official Microsoft docs

- [Manage Windows update rings in Intune](https://learn.microsoft.com/en-us/intune/intune-service/protect/windows-10-update-rings)
- [Windows Autopatch overview](https://learn.microsoft.com/en-us/windows/deployment/windows-autopatch/overview/windows-autopatch-overview)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Windows Update Rings and Autopatch Plan Kit (early access)](https://ericbuilds.xyz/kits/intune-update-rings-autopatch-plan/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=intune-update-rings). Decision guide, ring-settings runbook, Autopatch group plan and an Excel workbook for designing update rings. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Design a four-ring Intune update plan for 800 Windows laptops. Give me ring names, deferrals,
deadlines, grace periods, pilot population size and success checks after the first patch Tuesday.
Tell me what to verify before widening each ring.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[A Windows device will not install updates](15-windows-update-troubleshooting.md) | [Co-management: who owns which workload](13-comanagement-workloads.md) | [SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md)

---

[Previous: Co-management: who owns which workload](13-comanagement-workloads.md) | [Next: A Windows device will not install updates](15-windows-update-troubleshooting.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

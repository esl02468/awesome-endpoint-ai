# 01. A device stopped checking in to Intune

> Before you blame the policy, prove the device is actually talking to Intune.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 1: Intune foundations | Beginner | Intune / Windows | about 25 min |

## The problem

You assigned a policy or app, waited, and nothing happened. The portal shows a **Last check-in** from days ago, or the status says *Pending*. Users say "my laptop never got it".

## Why it happens

Intune is a pull system. The device checks in on its own schedule and after a few triggers (enrollment, sign-in, a manual sync). If it cannot reach the service, has no signed-in user, is asleep, or lost its enrollment, it never asks, so it never learns about your change. Most "policy bugs" in the first week of a rollout are really *check-in* problems.

## Fix steps

1. In the Intune admin center open the device and note **Last check-in**, **Primary user**, **Ownership** and **Compliance**. Anything older than a day or two on an always-on laptop deserves a look.
2. Decide whether the device is *stale* (off, left the company, reimaged) or *silent* (online but not checking in). Stale devices need cleanup. Silent ones need diagnosis.
3. On a silent device, confirm it is still enrolled: run `dsregcmd /status` and look for `AzureAdJoined : YES` and an `MdmUrl` value.
4. Trigger a sync from the device (Settings > Accounts > Access work or school > your account > Info > Sync) and watch whether *Last check-in* moves.
5. Only then send a remote **Sync** from the portal or Graph. If a remote sync does not move the timestamp either, check network, time, and the enrollment itself.
6. Record what you found (stale, silent-recovered, silent-broken) so the next person does not repeat the work.

## PowerShell snippet

**List Windows devices that have not checked in for 3+ days (read-only)**

```powershell
# Read-only. Needs: Install-Module Microsoft.Graph.DeviceManagement
Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.Read.All' -NoWelcome

$cutoff = (Get-Date).AddDays(-3)

Get-MgDeviceManagementManagedDevice -Filter "operatingSystem eq 'Windows'" -All |
    Where-Object { $_.LastSyncDateTime -lt $cutoff } |
    Sort-Object LastSyncDateTime |
    Select-Object DeviceName, UserPrincipalName, LastSyncDateTime, ComplianceState |
    Format-Table -AutoSize
```

**Preview a remote sync for one device (nothing is sent because of -WhatIf)**

```powershell
# Needs the DeviceManagementManagedDevices.PrivilegedOperations.All scope.
Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.PrivilegedOperations.All' -NoWelcome

$deviceId = '00000000-0000-0000-0000-000000000000'   # replace with the managed device id
Sync-MgDeviceManagementManagedDevice -ManagedDeviceId $deviceId -WhatIf
# Remove -WhatIf only after you have confirmed this is the right device.
```

**Safe by default:** The first snippet only reads. The second ends in `-WhatIf`, so it prints what it *would* do and sends nothing.

## How it fails

- A sync request is a *nudge*, not a command. A powered-off or offline device ignores it until it wakes up.
- The *Last check-in* time can lag the real state. Do not declare a device dead after one look.
- Shared or kiosk devices with no signed-in user can look silent while being healthy.
- If the device was removed from Entra ID or retired in Intune, no amount of syncing helps. It needs re-enrollment.

## Official Microsoft docs

- [Sync devices (Intune)](https://learn.microsoft.com/en-us/intune/intune-service/remote-actions/device-sync)
- [Get-MgDeviceManagementManagedDevice](https://learn.microsoft.com/en-us/powershell/module/microsoft.graph.devicemanagement/get-mgdevicemanagementmanageddevice)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune & Autopilot Health Check (Self-serve)](https://ericbuilds.xyz/kits/health-check/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=intune-device-not-syncing). A read-only PowerShell check of Intune enrollment, Autopilot, compliance and updates. It writes an HTML report and changes nothing. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
I manage Intune. Windows devices show a last check-in older than 3 days. Ask me for the exact
evidence you need one step at a time (portal fields, dsregcmd output, network details). Then rank
the likely causes and give me only read-only checks first.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[A policy shows Assigned but the setting is not on the device](03-intune-policy-not-applying.md) | [Devices show Not compliant and nobody knows why](04-intune-compliance-not-compliant.md) | [PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md)

---

[Next: Win32 app or script failed with no clear error](02-intune-win32-app-failed-no-error.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

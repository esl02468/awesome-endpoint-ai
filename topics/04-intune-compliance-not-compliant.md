# 04. Devices show Not compliant and nobody knows why

> Compliance is a list of rules. Find the one rule that is failing.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 1: Intune foundations | Beginner | Intune / Windows | about 30 min |

## The problem

Users get blocked by Conditional Access because Intune says *Not compliant*. The overall state does not say which setting is the problem.

## Why it happens

Compliance is evaluated per setting inside each compliance policy. One failing setting (BitLocker, a minimum OS version, a firewall rule, an expired health attestation) makes the whole device non-compliant. A device with **no** policy assigned can also be flagged, depending on the tenant's *mark devices with no policy* setting.

## Fix steps

1. List the non-compliant devices and sort by how long they have been that way. New ones usually mean a recent policy change.
2. Open one device, go to **Device compliance**, and open the failing policy. Read the **per-setting** status, not the overall status.
3. Group devices by failing setting. One setting failing on many devices is a policy or rollout issue. One device failing on many settings is a device issue.
4. Fix the cause. Do not widen the policy just to turn the report green.
5. Plan a grace period for rollouts that add new compliance rules (the *actions for noncompliance* schedule exists for this).
6. Re-sync a few devices and confirm the state clears. Document the result.

## PowerShell snippet

**List non-compliant Windows devices and their failing policies (read-only)**

```powershell
Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.Read.All' -NoWelcome

$devices = Get-MgDeviceManagementManagedDevice -Filter "complianceState eq 'noncompliant' and operatingSystem eq 'Windows'" -All

$rows = foreach ($d in $devices) {
    Get-MgDeviceManagementManagedDeviceCompliancePolicyState -ManagedDeviceId $d.Id |
        Where-Object { $_.State -ne 'compliant' } |
        Select-Object @{n='Device';e={$d.DeviceName}}, DisplayName, State
}

$rows | Sort-Object DisplayName | Format-Table -AutoSize
```

**Safe by default:** Read-only. It prints a table and changes nothing.

## How it fails

- The policy-level state can lag the setting-level state. Look at the per-setting detail.
- Stale devices (not seen for weeks) inflate the non-compliant count. Clean those up first.
- A Conditional Access policy that blocks on compliance without a grace window will lock people out the day you add a rule.
- Fixing the report instead of the cause (for example, lowering a minimum OS version) hides a real exposure.

## Official Microsoft docs

- [Get started with device compliance](https://learn.microsoft.com/en-us/intune/intune-service/protect/device-compliance-get-started)
- [Monitor device compliance](https://learn.microsoft.com/en-us/intune/intune-service/protect/compliance-policy-monitor)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune & Autopilot Health Check (Self-serve)](https://ericbuilds.xyz/kits/health-check/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=intune-compliance-not-compliant). A read-only PowerShell check of Intune enrollment, Autopilot, compliance and updates. It writes an HTML report and changes nothing. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
I will paste a table of non-compliant devices with the failing setting for each. Group them into
likely causes, tell me what to check first, and flag anything that looks like a stale device rather
than a real compliance gap.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[A device stopped checking in to Intune](01-intune-device-not-syncing.md) | [A policy shows Assigned but the setting is not on the device](03-intune-policy-not-applying.md) | [PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md)

---

[Previous: A policy shows Assigned but the setting is not on the device](03-intune-policy-not-applying.md) | [Next: Getting a device into Autopilot: the hardware hash](05-autopilot-hardware-hash.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

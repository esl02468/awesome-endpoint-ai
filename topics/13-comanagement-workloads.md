# 13. Co-management: who owns which workload

> Co-management fails quietly when two systems both think they own the same thing.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 3: App packaging, SCCM and co-management | Intermediate | SCCM + Intune | about 40 min |

## The problem

You are moving from SCCM to Intune gradually. Some policies apply twice, some not at all, and nobody can say whether a given device's updates come from WSUS or Windows Update for Business.

## Why it happens

In co-management a **workload** (compliance policies, device configuration, Windows update policies, endpoint protection, app deployment and others) is owned by either Configuration Manager or Intune, at a given moment for a given collection. If the slider is wrong or the pilot collection is wrong, you get overlap, gaps and confusion.

## Fix steps

1. Write a table: each workload > who owns it today > who should own it > pilot collection > date.
2. Confirm the prerequisites: Entra hybrid join or Entra join, a supported client version, the cloud management gateway or internet access to Intune as needed.
3. Move **one** workload at a time and to a pilot collection first.
4. Verify on a pilot device: the policy source, the log line, and the device state in both consoles.
5. Handle the overlaps explicitly: turn off the old policy (for example, GPO or ConfigMgr baseline) only after the new one is confirmed.
6. Keep a rollback plan: moving the slider back to Configuration Manager is possible, but the settings that Intune applied may remain until cleaned up.

## PowerShell snippet

**Check co-management signs on a client (read-only)**

```powershell
# Join state, from dsregcmd
dsregcmd /status | Select-String -Pattern 'AzureAdJoined|DomainJoined|MdmUrl' |
    ForEach-Object { $_.Line.Trim() }

# Client service and the co-management handler log
Get-Service -Name CcmExec -ErrorAction SilentlyContinue | Select-Object Name, Status

$log = Join-Path $env:WinDir 'CCM\Logs\CoManagementHandler.log'
if (Test-Path -LiteralPath $log) {
    Get-Content -LiteralPath $log -Tail 40
}
else {
    'CoManagementHandler.log not found. Co-management may not be enabled for this device.'
}
```

**Safe by default:** Reads join state, service state and a log. Nothing is changed.

## How it fails

- Workload switched for *All Systems* instead of a pilot collection.
- Both a GPO and an Intune profile set the same setting and the latest writer wins at random times.
- Update workload moved to Intune while the old SCCM deployment still targets the same devices.
- The device is not hybrid-joined, so the Intune side never enrolls.

## Official Microsoft docs

- [What is co-management?](https://learn.microsoft.com/en-us/intune/configmgr/comanage/overview)
- [Co-management workloads](https://learn.microsoft.com/en-us/intune/configmgr/comanage/workloads)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [SCCM-to-Intune Migration Workbook](https://ericbuilds.xyz/kits/sccm-to-intune-migration-workbook/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=comanagement-workloads). A co-management planning workbook: workload plan, prerequisites, pilot waves, risks and a cutover checklist, with links to Microsoft's documentation. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Help me plan a co-management workload move. I will give you my current setup (hybrid join,
collections, which workloads I own). Produce a pilot-first order, the verification step for each
workload, and the rollback plan.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[SCCM client not reporting or not getting policy](12-sccm-client-health.md) | [Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md) | [SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md)

---

[Previous: SCCM client not reporting or not getting policy](12-sccm-client-health.md) | [Next: Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

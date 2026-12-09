# 16. SCCM software updates: sync, ADRs and deployments

> Sync first. Then rules. Then deployments. Then clients.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 4: Windows patching | Advanced | SCCM / MECM | about 45 min |

## The problem

New patches do not appear in the console, an automatic deployment rule (ADR) did not run, or clients scan but never install.

## Why it happens

Patching in Configuration Manager is a chain: the software update point syncs the catalog, an ADR or manual process selects updates and creates a deployment, content is distributed, and clients evaluate and install within maintenance windows. Any link that breaks looks like "patching is broken".

## Fix steps

1. Check the last **sync** result and time in the console and in `wsyncmgr.log` on the site server.
2. Confirm the product and classification list includes what you expect.
3. Check each ADR's **last run** and whether it is enabled. Read the ADR run log for errors.
4. Confirm the deployment package has been distributed to the distribution points clients use.
5. On a client check `WUAHandler.log`, `UpdatesDeployment.log` and `UpdatesHandler.log`.
6. Check maintenance windows. A device outside every window will not install a non-urgent update.

## PowerShell snippet

**Read recent sync results and ADR run times (read-only, on the site server / console)**

```powershell
param(
    [string]$SyncLog = 'D:\Program Files\Microsoft Configuration Manager\Logs\wsyncmgr.log'
)

if (Test-Path -LiteralPath $SyncLog) {
    Select-String -LiteralPath $SyncLog -Pattern 'Sync succeeded|Sync failed|Done with sync|ERROR' |
        Select-Object -Last 15 | ForEach-Object { $_.Line }
}
else {
    "Log not found at $SyncLog. Adjust -SyncLog to your site server's Logs folder."
}

# In the ConfigMgr console PowerShell (site drive set):
Get-CMSoftwareUpdateAutoDeploymentRule |
    Select-Object Name, LastRunTime, AutoDeploymentEnabled |
    Format-Table -AutoSize
```

**Safe by default:** Only reads log files and ADR properties.

## How it fails

- Syncing a very large product list slows every sync. Trim what you do not use.
- Superseded updates are still in the catalog but should not be deployed. Check supersedence settings.
- The default log path is an example. Your site's install path is different.
- An ADR that creates a new deployment every month needs cleanup or the console fills up.

## Official Microsoft docs

- [Synchronize software updates](https://learn.microsoft.com/en-us/intune/configmgr/sum/get-started/synchronize-software-updates)
- [Introduction to software updates](https://learn.microsoft.com/en-us/intune/configmgr/sum/understand/software-updates-introduction)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [SCCM-to-Intune Migration Readiness & Co-Management Audit Kit](https://ericbuilds.xyz/kits/sccm-intune-migration-audit-kit/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=sccm-software-update-sync). Read-only ConfigMgr and Intune collectors, a 7-workload readiness workbook and a wave plan. Offline-tested only; the score is the kit's own heuristic. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Give me a diagnostic order for 'SCCM patches are not installing' with three questions to answer at
each stage: sync, selection (ADR), distribution, client scan, client install. For each, name the log
to read.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[A Windows device will not install updates](15-windows-update-troubleshooting.md) | [Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md) | [SCCM client not reporting or not getting policy](12-sccm-client-health.md)

---

[Previous: A Windows device will not install updates](15-windows-update-troubleshooting.md) | [Next: PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

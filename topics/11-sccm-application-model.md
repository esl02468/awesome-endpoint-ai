# 11. SCCM/MECM: applications, deployment types and detection methods

> The application model is detection-first. Learn that and the rest follows.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 3: App packaging, SCCM and co-management | Intermediate | SCCM / MECM | about 40 min |

## The problem

A deployment shows *Unknown*, *Requirements not met*, or installs again and again. The old package/program habits do not transfer.

## Why it happens

Configuration Manager's application model separates the *application* (metadata), the *deployment type* (how to install, how to detect, requirements) and the *deployment* (who gets it and when). The client evaluates detection first. If detection says installed, it does nothing. If requirements fail, it skips. Most surprises are detection or requirement logic.

## Fix steps

1. Open the application and its deployment type. Read the **Detection Method** and **Requirements** tabs first.
2. On the client, check `AppEnforce.log`, `AppDiscovery.log` and `AppIntentEval.log` in the CCM logs folder.
3. Decide whether this should be an *application* or a legacy *package*. Use applications for anything that needs detection or supersedence.
4. Use a pilot collection and a *Required* deployment with a deadline in the near future for testing.
5. Plan supersedence and uninstall behaviour before you ship version 2.
6. Review your inventory of apps for ones with no deployments and for expired or retired ones.

## PowerShell snippet

**List applications with their deployment counts (read-only, run in the ConfigMgr console PowerShell)**

```powershell
# Start from Configuration Manager console > Connect via Windows PowerShell, or:
#   Import-Module "$($env:SMS_ADMIN_UI_PATH)\..\ConfigurationManager.psd1"
#   Set-Location "<SiteCode>:"
Get-CMApplication -Fast |
    Select-Object LocalizedDisplayName, SoftwareVersion, NumberOfDeploymentTypes, NumberOfDeployments, IsExpired |
    Sort-Object LocalizedDisplayName |
    Format-Table -AutoSize
```

**Read the client's app evaluation log lines (read-only, on a client)**

```powershell
$log = Join-Path $env:WinDir 'CCM\Logs\AppEnforce.log'
if (Test-Path -LiteralPath $log) {
    Get-Content -LiteralPath $log -Tail 60
}
else {
    "No AppEnforce.log found. Is the Configuration Manager client installed?"
}
```

**Safe by default:** Both snippets read only. Creating or editing applications should always be tested on a pilot collection first.

## How it fails

- Detection that matches the *old* version blocks the update from installing.
- Requirement rules hide an app instead of failing it, so it can look like the deployment never arrived.
- Detection that references a user profile path fails when the app installs as SYSTEM.
- Retiring an app does not remove it from devices. Plan the uninstall.

## Official Microsoft docs

- [Introduction to application management](https://learn.microsoft.com/en-us/intune/configmgr/apps/understand/introduction-to-application-management)
- [Create applications](https://learn.microsoft.com/en-us/intune/configmgr/apps/deploy-use/create-applications)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [SCCM-to-Intune Migration Workbook](https://ericbuilds.xyz/kits/sccm-to-intune-migration-workbook/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=sccm-application-model). A co-management planning workbook: workload plan, prerequisites, pilot waves, risks and a cutover checklist, with links to Microsoft's documentation. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Explain the SCCM application model to me using one real app. Walk me through application, deployment
type, detection method, requirements and deployment. Then give me a client-side troubleshooting
order using the CCM logs.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Detection rules that tell the truth](10-win32-detection-rules.md) | [SCCM client not reporting or not getting policy](12-sccm-client-health.md) | [Co-management: who owns which workload](13-comanagement-workloads.md)

---

[Previous: Detection rules that tell the truth](10-win32-detection-rules.md) | [Next: SCCM client not reporting or not getting policy](12-sccm-client-health.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

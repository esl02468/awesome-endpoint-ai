# 17. PowerShell + Microsoft Graph: your first Intune report

> Read-only scopes, one query, one CSV. Do not start with write permissions.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 5: PowerShell and automation | Beginner | PowerShell / Graph | about 35 min |

## The problem

Reports in the portal are slow or limited, and exports are manual. You want a repeatable inventory you can run when asked.

## Why it happens

The Microsoft Graph PowerShell SDK lets you query Intune with the permissions you grant to your session. Starting with **read-only scopes** keeps risk low while you learn the data model. The same pattern scales to scheduled reports later.

## Fix steps

1. Install the Graph SDK modules you need (not the whole meta-module if you can avoid it) and update them regularly.
2. Connect with the narrowest scope that works (for example `DeviceManagementManagedDevices.Read.All`).
3. Query with `-All` for paging and `-Filter` to reduce the data returned.
4. Select the properties you need and write them to CSV. Treat the file as sensitive.
5. Run it as yourself first. Move to an app registration with certificate auth only after the report is stable.
6. Disconnect when you are done.

## PowerShell snippet

**Export a Windows device inventory (read-only, export gated by -WhatIf)**

```powershell
param(
    [string]$OutFile = (Join-Path $env:TEMP 'intune-windows-devices.csv')
)

Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.Read.All' -NoWelcome

$rows = Get-MgDeviceManagementManagedDevice -Filter "operatingSystem eq 'Windows'" -All |
    Select-Object DeviceName, UserPrincipalName, OsVersion, Manufacturer, Model, SerialNumber,
                  ComplianceState, LastSyncDateTime, EnrolledDateTime

"{0} Windows devices found." -f @($rows).Count

$rows | Export-Csv -Path $OutFile -NoTypeInformation -WhatIf
# Remove -WhatIf to write the file. It contains user principal names and serial numbers.

Disconnect-MgGraph | Out-Null
```

**Safe by default:** Read-only scope. The CSV write is behind `-WhatIf`.

## How it fails

- Missing `-All` returns only the first page and the report is quietly incomplete.
- Granting `ReadWrite` scopes "just in case" turns a mistake into an incident.
- Serial numbers and user names in a CSV on a shared drive are a data exposure.
- SDK version changes can rename properties. Pin the version for scheduled jobs.

## Official Microsoft docs

- [Get started with Microsoft Graph PowerShell](https://learn.microsoft.com/en-us/powershell/microsoftgraph/get-started)
- [Intune Graph API overview](https://learn.microsoft.com/en-us/graph/api/resources/intune-graph-overview)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune & Autopilot Health Check (Self-serve)](https://ericbuilds.xyz/kits/health-check/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=powershell-graph-reporting). A read-only PowerShell check of Intune enrollment, Autopilot, compliance and updates. It writes an HTML report and changes nothing. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Teach me Microsoft Graph PowerShell for Intune in three lessons: connect with least privilege, query
with filters and paging, export safely. After each lesson give me a read-only exercise and check my
answer.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Writing PowerShell you can safely run on real devices](18-powershell-safe-scripting.md) | [A device stopped checking in to Intune](01-intune-device-not-syncing.md) | [Devices show Not compliant and nobody knows why](04-intune-compliance-not-compliant.md)

---

[Previous: SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md) | [Next: Writing PowerShell you can safely run on real devices](18-powershell-safe-scripting.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

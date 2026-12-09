# 12. SCCM client not reporting or not getting policy

> Service, site assignment, policy, then network. In that order.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 3: App packaging, SCCM and co-management | Intermediate | SCCM / MECM | about 40 min |

## The problem

A device shows as *inactive* in the console, has no recent hardware inventory, or does not run deployments.

## Why it happens

The ConfigMgr client has to be installed, running, assigned to a site, able to find a management point, and able to download policy. Broken WMI, a stopped service, a bad certificate, a boundary-group gap or a blocked port each give the same symptom: the device goes quiet.

## Fix steps

1. Verify the `CcmExec` service exists and is running.
2. Read the client version and assigned site code to see if the client is healthy and in the right site.
3. Check `ClientIDManagerStartup.log`, `LocationServices.log` and `PolicyAgent.log` for the first obvious error.
4. Confirm the device is in a boundary group that gives it a management point.
5. Trigger a machine policy retrieval. If the log shows a policy request and response, the plumbing works.
6. Only reinstall or repair the client after you have a reason. Capture logs first.

## PowerShell snippet

**Read client state (read-only)**

```powershell
$svc = Get-Service -Name CcmExec -ErrorAction SilentlyContinue
if (-not $svc) { 'CcmExec service not found: client not installed.'; return }
"CcmExec service : $($svc.Status)"

$client = Get-CimInstance -Namespace 'root\ccm' -ClassName 'SMS_Client' -ErrorAction SilentlyContinue
"Client version  : $($client.ClientVersion)"

$site = Invoke-CimMethod -Namespace 'root\ccm' -ClassName 'SMS_Client' -MethodName 'GetAssignedSite' -ErrorAction SilentlyContinue
"Assigned site   : $($site.sSiteCode)"
```

**Trigger Machine Policy Retrieval, with -WhatIf support**

```powershell
function Invoke-CMMachinePolicyRefresh {
    [CmdletBinding(SupportsShouldProcess)]
    param()

    $machinePolicyRetrieval = '{00000000-0000-0000-0000-000000000021}'
    if ($PSCmdlet.ShouldProcess($env:COMPUTERNAME, 'Trigger Machine Policy Retrieval')) {
        Invoke-CimMethod -Namespace 'root\ccm' -ClassName 'SMS_Client' -MethodName 'TriggerSchedule' `
            -Arguments @{ sScheduleID = $machinePolicyRetrieval } | Out-Null
    }
}

Invoke-CMMachinePolicyRefresh -WhatIf   # preview; remove -WhatIf to run
```

**Safe by default:** First snippet reads. The second is a harmless policy refresh, but it still ends in `-WhatIf` so you opt in.

## How it fails

- `GetAssignedSite` returns nothing if WMI is broken. That result tells you WMI needs attention, not that the site is missing.
- Logs are on the client. If it is offline you cannot read them remotely.
- Reinstalling the client over a certificate problem just reinstalls the problem.
- Mass remediation scripts that restart the service on every device can mask a site-wide issue.

## Official Microsoft docs

- [Monitor Configuration Manager clients](https://learn.microsoft.com/en-us/intune/configmgr/core/clients/manage/monitor-clients)
- [Log files in Configuration Manager](https://learn.microsoft.com/en-us/intune/configmgr/core/plan-design/hierarchy/log-files)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [SCCM-to-Intune Migration Readiness & Co-Management Audit Kit](https://ericbuilds.xyz/kits/sccm-intune-migration-audit-kit/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=sccm-client-health). Read-only ConfigMgr and Intune collectors, a 7-workload readiness workbook and a wave plan. Offline-tested only; the score is the kit's own heuristic. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
I will paste output from ClientIDManagerStartup.log, LocationServices.log and PolicyAgent.log lines
(sanitised). Tell me which stage the client is stuck in: install, site assignment, management point
discovery, or policy download. Then give me a read-only next check.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[SCCM/MECM: applications, deployment types and detection methods](11-sccm-application-model.md) | [Co-management: who owns which workload](13-comanagement-workloads.md) | [SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md)

---

[Previous: SCCM/MECM: applications, deployment types and detection methods](11-sccm-application-model.md) | [Next: Co-management: who owns which workload](13-comanagement-workloads.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

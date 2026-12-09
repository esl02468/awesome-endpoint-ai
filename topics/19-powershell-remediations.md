# 19. Intune Remediations: detect, then fix, then prove

> A good remediation is two small scripts and an honest exit code.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 5: PowerShell and automation | Advanced | Intune / PowerShell | about 45 min |

## The problem

You want Intune to find a known problem on devices and fix it automatically, without creating a new problem.

## Why it happens

Remediations run a *detection* script, and if it exits non-zero they run a *remediation* script on a schedule. The device reports the result. It is powerful because it runs unattended, and risky for the same reason. Small, idempotent scripts with clear exit codes are the safe pattern.

## Fix steps

1. Describe the problem in one sentence and define how to detect it with a read-only check.
2. Write the detection script: exit 0 = healthy, exit 1 = needs remediation. Output one line of status.
3. Write the remediation script to change **only** what is needed and to be safe to run twice.
4. Run both locally as SYSTEM (for example with PsExec in a lab) on a test VM.
5. Assign to a pilot group on an infrequent schedule. Review the results in the portal.
6. Widen the scope and the frequency step by step, and keep a way to disable the remediation quickly.

## PowerShell snippet

**Detection: is the Windows Update service disabled? (read-only)**

```powershell
# detect.ps1
$svc = Get-Service -Name wuauserv -ErrorAction SilentlyContinue
if ($null -eq $svc) { Write-Output 'wuauserv not found'; exit 1 }

if ($svc.StartType -eq 'Disabled') {
    Write-Output 'wuauserv is Disabled'
    exit 1   # triggers remediation
}

Write-Output "wuauserv start type: $($svc.StartType)"
exit 0
```

**Remediation: set it back to Manual (preview by default)**

```powershell
# remediate.ps1  -- the example is guarded by -WhatIf. Remove it only after pilot testing.
$svc = Get-Service -Name wuauserv -ErrorAction Stop

if ($svc.StartType -eq 'Disabled') {
    Set-Service -Name wuauserv -StartupType Manual -WhatIf
    Write-Output 'Would set wuauserv to Manual.'
}
else {
    Write-Output 'Nothing to do.'
}
exit 0
```

**Safe by default:** The detection script reads. The remediation script uses `-WhatIf`, so as written it only reports what it would do.

## How it fails

- A remediation that is not idempotent can make things worse each time it runs.
- Wrong exit codes: a detection that exits 0 on error hides the problem.
- Running in the wrong bitness or user context gives different results from your test.
- Setting an hourly schedule on a heavy script slows devices. Start daily or weekly.

## Official Microsoft docs

- [Remediations in Intune](https://learn.microsoft.com/en-us/intune/intune-service/fundamentals/remediations)
- [Set-Service](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/set-service)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Remediations Pack (early access)](https://ericbuilds.xyz/kits/intune-remediations-pack/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=powershell-remediations). Detect-and-fix and detect-only Remediation scripts. Early access; read the product page for its testing status. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Help me design an Intune Remediation for this problem (I will describe it). Write a read-only
detection script, an idempotent remediation script with -WhatIf during testing, the exit-code logic,
a pilot plan and a rollback step.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Writing PowerShell you can safely run on real devices](18-powershell-safe-scripting.md) | [Win32 app or script failed with no clear error](02-intune-win32-app-failed-no-error.md) | [A Windows device will not install updates](15-windows-update-troubleshooting.md)

---

[Previous: Writing PowerShell you can safely run on real devices](18-powershell-safe-scripting.md) | [Next: Macs: is it enrolled, and in which MDM?](20-macos-intune-and-jamf-enrollment.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

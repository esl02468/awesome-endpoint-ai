# 18. Writing PowerShell you can safely run on real devices

> -WhatIf, -Confirm, try/catch and a log. Four habits that prevent the bad day.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 5: PowerShell and automation | Intermediate | PowerShell | about 40 min |

## The problem

A script that worked on one machine deleted the wrong files, restarted the wrong service, or failed halfway and left things half-changed.

## Why it happens

PowerShell will do exactly what you tell it, to everything you pass in. Scripts that change things need a *preview* mode, input validation, error handling, and an audit trail. These are built into the language (`SupportsShouldProcess`), but only if you use them.

## Fix steps

1. Start every change-making function with `[CmdletBinding(SupportsShouldProcess)]`.
2. Wrap each change in `if ($PSCmdlet.ShouldProcess(target, action)) { ... }`.
3. Validate inputs (`ValidateScript`, `Test-Path`) before touching anything.
4. Use `try { } catch { }` with `-ErrorAction Stop` so errors are caught and not skipped.
5. Log what you did (`Start-Transcript` or your own log file).
6. Run with `-WhatIf` on a test target, read the output, then run for real on a pilot.

## PowerShell snippet

**A safe-by-default cleanup function (preview first)**

```powershell
function Remove-OldTempFile {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory)]
        [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
        [string]$Path,

        [ValidateRange(1, 3650)]
        [int]$OlderThanDays = 30
    )

    $cutoff = (Get-Date).AddDays(-$OlderThanDays)

    Get-ChildItem -LiteralPath $Path -Filter '*.tmp' -File -ErrorAction Stop |
        Where-Object { $_.LastWriteTime -lt $cutoff } |
        ForEach-Object {
            if ($PSCmdlet.ShouldProcess($_.FullName, 'Delete')) {
                try   { Remove-Item -LiteralPath $_.FullName -ErrorAction Stop }
                catch { Write-Warning "Could not delete $($_.FullName): $($_.Exception.Message)" }
            }
        }
}

# Preview what would be deleted from a test folder. Nothing is removed with -WhatIf.
Remove-OldTempFile -Path $env:TEMP -OlderThanDays 60 -WhatIf
```

**Safe by default:** The example only deletes `.tmp` files older than a cutoff and is called with `-WhatIf`.

## How it fails

- `-WhatIf` only protects commands that support it. A native `.exe` or `Invoke-Expression` ignores it.
- A catch block that does nothing hides failures. Always write or throw something.
- `-Confirm:$false` in a pipeline removes the last safety net. Use it only after testing.
- Testing on your own laptop is not the same as running as SYSTEM on a locked-down device.

## Official Microsoft docs

- [Everything you wanted to know about ShouldProcess](https://learn.microsoft.com/en-us/powershell/scripting/learn/deep-dives/everything-about-shouldprocess)
- [about_Try_Catch_Finally](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_try_catch_finally)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Remediations Pack (early access)](https://ericbuilds.xyz/kits/intune-remediations-pack/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=powershell-safe-scripting). Detect-and-fix and detect-only Remediation scripts. Early access; read the product page for its testing status. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Review this PowerShell script (I will paste it) for safety. Does it support -WhatIf? What happens if
input is empty or wrong? What would a failure halfway through leave behind? Rewrite it with
SupportsShouldProcess, validation, try/catch and logging.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Intune Remediations: detect, then fix, then prove](19-powershell-remediations.md) | [PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md) | [Packaging a classic installer as an Intune Win32 app](09-win32-packaging-basics.md)

---

[Previous: PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md) | [Next: Intune Remediations: detect, then fix, then prove](19-powershell-remediations.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

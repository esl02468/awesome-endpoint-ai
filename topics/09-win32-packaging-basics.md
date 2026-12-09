# 09. Packaging a classic installer as an Intune Win32 app

> Wrap it, give it a silent command, give it a detection rule, test as SYSTEM.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 3: App packaging, SCCM and co-management | Beginner | Intune / Windows | about 45 min |

## The problem

You have an .exe or .msi and need Intune to install it silently on hundreds of devices, with a way to know whether it worked.

## Why it happens

Intune installs Win32 apps from an `.intunewin` package built by Microsoft's Content Prep Tool. It runs your install command (usually as SYSTEM), and then runs your detection rule to decide if the app is present. Missing silent switches, wrong working directory and a loose detection rule cause most failures.

## Fix steps

1. Collect the installer, its silent switches, and an uninstall command. Test the switches in a clean VM.
2. Put everything in one source folder and note the setup file name.
3. Build the package with the Content Prep Tool (`IntuneWinAppUtil.exe`).
4. In Intune add a *Windows app (Win32)*, upload the package, and enter install and uninstall commands.
5. Add a detection rule that proves the *right version* is present (topic 10).
6. Assign to a pilot group as *Available* first, test as SYSTEM, read the logs, then widen.

## PowerShell snippet

**A wrapper that checks inputs and supports -WhatIf before running the packaging tool**

```powershell
function New-Win32Package {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)][string]$SourceFolder,
        [Parameter(Mandatory)][string]$SetupFile,
        [Parameter(Mandatory)][string]$OutputFolder,
        [string]$ToolPath = '.\IntuneWinAppUtil.exe'
    )

    if (-not (Test-Path -LiteralPath $ToolPath))   { throw "Content Prep Tool not found: $ToolPath" }
    if (-not (Test-Path -LiteralPath $SourceFolder)) { throw "Source folder not found: $SourceFolder" }
    if (-not (Test-Path -LiteralPath (Join-Path $SourceFolder $SetupFile))) { throw "Setup file not in source folder: $SetupFile" }

    if ($PSCmdlet.ShouldProcess($SourceFolder, "Create .intunewin in $OutputFolder")) {
        New-Item -ItemType Directory -Path $OutputFolder -Force | Out-Null
        & $ToolPath -c $SourceFolder -s $SetupFile -o $OutputFolder -q
    }
}

# Preview only (nothing is created because of -WhatIf):
New-Win32Package -SourceFolder 'C:\Packaging\7zip\src' -SetupFile '7z.msi' -OutputFolder 'C:\Packaging\7zip\out' -WhatIf
```

**Safe by default:** The wrapper validates paths and only runs the tool if `ShouldProcess` allows it. The example call ends in `-WhatIf`.

## How it fails

- An installer that works when you run it, but prompts under SYSTEM, will hang the install.
- Putting the wrong file as the setup file means the tool succeeds but the app never installs.
- Large packages and slow networks hit the download timeout on remote workers.
- Tools you assume are on the device (a runtime, a VC++ redistributable) may not be. Package dependencies.

## Official Microsoft docs

- [Prepare a Win32 app for Intune](https://learn.microsoft.com/en-us/intune/intune-service/apps/apps-win32-prepare)
- [Add a Win32 app](https://learn.microsoft.com/en-us/intune/intune-service/apps/apps-win32-add)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Win32 App Packaging Kit (early access)](https://ericbuilds.xyz/kits/intune-win32-packaging-kit/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=win32-packaging-basics). Runbook, detection and requirement templates, install wrappers and an Excel tracker for packaging classic .exe/.msi apps as Intune Win32 apps. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
I need to package an installer (I will give you the product and the silent switches I tested) as an
Intune Win32 app. Write the install command, uninstall command, return codes and a first-draft
detection rule, and tell me exactly how to test them as SYSTEM.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Detection rules that tell the truth](10-win32-detection-rules.md) | [Win32 app or script failed with no clear error](02-intune-win32-app-failed-no-error.md) | [SCCM/MECM: applications, deployment types and detection methods](11-sccm-application-model.md)

---

[Previous: Autopilot hangs or times out on the Enrollment Status Page](08-autopilot-esp-timeout.md) | [Next: Detection rules that tell the truth](10-win32-detection-rules.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

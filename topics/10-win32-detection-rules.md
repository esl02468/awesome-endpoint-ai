# 10. Detection rules that tell the truth

> A loose detection rule turns a failed install into a green tick.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 3: App packaging, SCCM and co-management | Intermediate | Intune / SCCM / Windows | about 35 min |

## The problem

Apps show *Installed* when they are not, or reinstall in a loop, or show *Failed* after a clean install.

## Why it happens

Detection is a separate question from installation. Intune (and SCCM) ask: "does this look installed?" using your rule. If it checks only for a folder that an old version also creates, you get false positives. If it checks a path that is 32-bit redirected, or a version string with a different format, you get false negatives.

## Fix steps

1. Pick the *most specific* thing the installer creates: MSI product code, a versioned file, or a registry value that holds the version.
2. Prefer version comparison (greater than or equal) over mere existence when you will ship updates.
3. If you use a script rule: exit code 0 **and** something written to standard output means detected. Anything else means not detected.
4. Check bitness. Run the detection script in the same bitness setting as your assignment. The default may be 32-bit.
5. Test three cases on a VM: clean machine (not detected), after install (detected), after uninstall (not detected).
6. Write the rule down next to the app so the next admin can read the logic.

## PowerShell snippet

**A custom detection script that checks a file's version (read-only)**

```powershell
# Intune custom detection: exit 0 AND write to stdout = detected.
$path    = Join-Path $env:ProgramFiles 'Contoso App\contoso.exe'
$minimum = [version]'2.4.0'

try {
    if (Test-Path -LiteralPath $path -PathType Leaf) {
        $raw = (Get-Item -LiteralPath $path).VersionInfo.FileVersion
        $installed = [version](($raw -split ' ')[0])
        if ($installed -ge $minimum) {
            Write-Output "Detected contoso.exe $installed"
            exit 0
        }
    }
}
catch {
    # Fall through to "not detected" on any parsing problem.
}
exit 1   # nothing on stdout = not detected
```

**Safe by default:** The script only reads a file's version. It never installs or removes anything.

## How it fails

- `FileVersion` text is not always a clean `1.2.3.4`. The parsing above handles the common case, not every vendor.
- Using `$env:ProgramFiles` in a 32-bit host can point to `Program Files (x86)`. Match the bitness setting.
- Detection that checks only the install folder misses upgrades and leaves old versions looking fine.
- Scripts that write warnings to standard output on failure can look like success. Keep failure output empty.

## Official Microsoft docs

- [Win32 app detection rules](https://learn.microsoft.com/en-us/intune/intune-service/apps/apps-win32-add)
- [Troubleshoot Win32 app installs](https://learn.microsoft.com/en-us/troubleshoot/mem/intune/app-management/develop-deliver-working-win32-app-via-intune)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune Win32 App Packaging Kit (early access)](https://ericbuilds.xyz/kits/intune-win32-packaging-kit/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=win32-detection-rules). Runbook, detection and requirement templates, install wrappers and an Excel tracker for packaging classic .exe/.msi apps as Intune Win32 apps. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Review this detection rule (I will paste it). Tell me how it can give a false positive or false
negative, how bitness affects it, and rewrite it so it checks the version. Include a three-case test
plan.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Packaging a classic installer as an Intune Win32 app](09-win32-packaging-basics.md) | [Win32 app or script failed with no clear error](02-intune-win32-app-failed-no-error.md) | [SCCM/MECM: applications, deployment types and detection methods](11-sccm-application-model.md)

---

[Previous: Packaging a classic installer as an Intune Win32 app](09-win32-packaging-basics.md) | [Next: SCCM/MECM: applications, deployment types and detection methods](11-sccm-application-model.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

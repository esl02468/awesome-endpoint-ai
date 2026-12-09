# 05. Getting a device into Autopilot: the hardware hash

> No registration, no Autopilot experience. Start with the hash.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 2: Autopilot | Beginner | Autopilot / Windows | about 30 min |

## The problem

You have a new or reimaged device and need it to go through Autopilot. It is not in the Autopilot devices list, so it falls into the normal Windows setup.

## Why it happens

Autopilot identifies a device by its hardware identity, a long hash built from hardware details, plus the serial number. A hardware vendor or reseller can register devices for you. For anything else you collect the hash and import it. A device that is not registered is invisible to Autopilot.

## Fix steps

1. Prefer vendor or reseller registration for new purchases. Hash collection by hand is for existing or one-off devices.
2. On the device, in an elevated PowerShell, read the hash from WMI (snippet below). It is read-only.
3. Save the serial number, Windows product ID (optional) and hash into a CSV with the three columns Intune expects.
4. Import in the Intune admin center: **Devices > Enrollment > Windows Autopilot devices > Import**. Imports can take several minutes.
5. Wait for the device to show a **Profile status** of *Assigned*. If you use group tags, set them on the import.
6. Keep a record of who registered what and when. Duplicate and stale Autopilot records cause confusing results later.

## PowerShell snippet

**Read the hash on this device and preview writing the CSV (read-only; -WhatIf prevents the write)**

```powershell
# Run in an elevated PowerShell on the device itself.
param(
    [string]$Path = (Join-Path $env:TEMP 'AutopilotHash.csv')
)

$detail = Get-CimInstance -Namespace 'root/cimv2/mdm/dmmap' -ClassName 'MDM_DevDetail_Ext01' `
    -Filter "InstanceID='Ext' AND ParentID='./DevDetail'"
$serial = (Get-CimInstance -ClassName Win32_BIOS).SerialNumber

if (-not $detail) { throw 'Hardware hash not available. Run elevated on a Windows 10/11 device.' }

[pscustomobject]@{
    'Device Serial Number' = $serial
    'Windows Product ID'   = ''
    'Hardware Hash'        = $detail.DeviceHardwareData
} | Export-Csv -Path $Path -NoTypeInformation -WhatIf
# Remove -WhatIf to actually write the CSV. Treat the file as sensitive device data.
```

**See what is already registered in your tenant (read-only)**

```powershell
Connect-MgGraph -Scopes 'DeviceManagementServiceConfig.Read.All' -NoWelcome

Get-MgDeviceManagementWindowsAutopilotDeviceIdentity -All |
    Select-Object SerialNumber, Manufacturer, Model, GroupTag, EnrollmentState, LastContactedDateTime |
    Sort-Object SerialNumber | Format-Table -AutoSize
```

**Safe by default:** The hash read is a WMI query. The CSV export is behind `-WhatIf`. The tenant listing only reads.

## How it fails

- Hash collected on a device that is later re-imaged or has its motherboard replaced can stop matching.
- Importing the same serial twice from different sources leaves duplicate records.
- A device already enrolled in another tenant will not register here until released there.
- Pasting the CSV in chat or tickets leaks device identifiers. Keep it in a controlled location.

## Official Microsoft docs

- [Manually register devices with Windows Autopilot](https://learn.microsoft.com/en-us/autopilot/add-devices)
- [Windows Autopilot overview](https://learn.microsoft.com/en-us/autopilot/overview)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Windows Autopilot Quick-Start Kit (early access)](https://ericbuilds.xyz/kits/autopilot-quick-start/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=autopilot-hardware-hash). Readiness check, hash collector, profile templates and a pilot checklist for a first user-driven Autopilot deployment. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Teach me how Windows Autopilot identifies a device and why registration matters. Quiz me with three
questions, then help me design a registration process for new purchases versus existing devices.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Autopilot profile not assigned to a registered device](06-autopilot-profile-and-group-tags.md) | [Autopilot pre-checks: network, time, TPM and firmware](07-autopilot-prerequisites-network-tpm.md) | [Autopilot hangs or times out on the Enrollment Status Page](08-autopilot-esp-timeout.md)

---

[Previous: Devices show Not compliant and nobody knows why](04-intune-compliance-not-compliant.md) | [Next: Autopilot profile not assigned to a registered device](06-autopilot-profile-and-group-tags.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

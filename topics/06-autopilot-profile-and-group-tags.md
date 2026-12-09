# 06. Autopilot profile not assigned to a registered device

> Registered is not the same as assigned.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 2: Autopilot | Intermediate | Autopilot / Windows | about 35 min |

## The problem

The device is in the Autopilot list, but the profile status stays *Not assigned* or *Assigning*, or it gets the wrong profile (user-driven vs self-deploying).

## Why it happens

Autopilot profiles are assigned to **groups**. A registered device only gets a profile when it is a member of a group that has one. Dynamic groups based on the group tag need correct rule syntax, and membership has to be evaluated before the profile can be assigned. Timing and rule typos cause most cases.

## Fix steps

1. Confirm the device's **Group tag** in the Autopilot devices list. Case and spelling matter.
2. Check the dynamic group rule that should match it. The device attribute is `devicePhysicalIds` with an `[OrderID]:` prefix for group tags.
3. Make sure the profile is assigned to that group (or to a group that contains it), and that no other profile also targets the device.
4. Wait for group membership to update, then for the profile to assign. Do not reimage in the meantime.
5. When the status is *Assigned*, test a single device before wiping a batch.
6. Keep a short table of group tag > group > profile so the next admin can read the design.

## PowerShell snippet

**Find registered devices without an assigned profile (read-only)**

```powershell
Connect-MgGraph -Scopes 'DeviceManagementServiceConfig.Read.All' -NoWelcome

Get-MgDeviceManagementWindowsAutopilotDeviceIdentity -All |
    Where-Object { $_.DeploymentProfileAssignmentStatus -notlike 'assigned*' } |
    Select-Object SerialNumber, GroupTag, DeploymentProfileAssignmentStatus, LastContactedDateTime |
    Sort-Object GroupTag, SerialNumber | Format-Table -AutoSize
```

**Example dynamic membership rule for a group tag of Sales (this is rule text, not code to run)**

```powershell
# Paste this into the dynamic device group's rule editor in Entra ID:
# (device.devicePhysicalIds -any (_ -eq "[OrderID]:Sales"))
#
# Quick check that the tag text matches exactly, using a variable:
$tag = 'Sales'
'(device.devicePhysicalIds -any (_ -eq "[OrderID]:{0}"))' -f $tag
```

**Safe by default:** Read-only. The second block prints a string you can paste into a rule editor.

## How it fails

- A group tag with a trailing space or different case does not match your rule.
- Assigning two profiles via two groups gives unpredictable results. Keep one profile per device.
- Dynamic group evaluation is not instant, so a device can sit unassigned for a while after registration.
- Changing a group tag on an existing record does not instantly re-profile a device that is already enrolled.

## Official Microsoft docs

- [Windows Autopilot profiles](https://learn.microsoft.com/en-us/autopilot/profiles)
- [Dynamic membership rules](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-membership)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Windows Autopilot Quick-Start Kit (early access)](https://ericbuilds.xyz/kits/autopilot-quick-start/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=autopilot-profile-and-group-tags). Readiness check, hash collector, profile templates and a pilot checklist for a first user-driven Autopilot deployment. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Help me design a group-tag scheme for Autopilot with three device types. For each, give me the tag,
the dynamic group rule, and the profile type. Then list what could go wrong in the first week.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Getting a device into Autopilot: the hardware hash](05-autopilot-hardware-hash.md) | [Autopilot hangs or times out on the Enrollment Status Page](08-autopilot-esp-timeout.md) | [Autopilot pre-checks: network, time, TPM and firmware](07-autopilot-prerequisites-network-tpm.md)

---

[Previous: Getting a device into Autopilot: the hardware hash](05-autopilot-hardware-hash.md) | [Next: Autopilot pre-checks: network, time, TPM and firmware](07-autopilot-prerequisites-network-tpm.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

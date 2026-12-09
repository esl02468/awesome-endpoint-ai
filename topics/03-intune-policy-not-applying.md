# 03. A policy shows Assigned but the setting is not on the device

> Assignment, filter, conflict, or timing. In that order.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 1: Intune foundations | Beginner | Intune / Windows | about 35 min |

## The problem

A configuration profile says *Succeeded* or *Pending*, but the setting is not applied. Or it applies to half your devices and not the rest.

## Why it happens

A policy only lands if the device is in the assigned group (or not in an *exclude* group), passes any assignment filter, is the right platform, and does not conflict with another policy for the same setting. Group membership can also lag behind reality, especially with dynamic groups.

## Fix steps

1. Open the profile and check **Assignments**: include vs exclude groups, and any **filter** (include or exclude mode).
2. Open the device's own *Device configuration* list. If the profile is missing, it is an assignment problem. If it is present with an error, it is a delivery or conflict problem.
3. Check group membership for the device *and* for the user. Device-targeted and user-targeted assignments evaluate differently.
4. Look for **Conflict** or **Error** states. Two profiles that set the same setting differently can both fail.
5. Check the device is enrolled and recent (topic 1). Confirm with `dsregcmd /status` that the join state is what you expect.
6. Change one thing at a time and re-check after a sync. Write the change down.

## PowerShell snippet

**Check the device join and MDM state locally (read-only)**

```powershell
# Run on the device. Reads only.
$status = dsregcmd /status
$status | Select-String -Pattern 'AzureAdJoined|DomainJoined|EnterpriseJoined|MdmUrl|TenantName|DeviceId' |
    ForEach-Object { $_.Line.Trim() }
```

**List classic configuration profiles and their assignment targets (read-only)**

```powershell
Connect-MgGraph -Scopes 'DeviceManagementConfiguration.Read.All' -NoWelcome

Get-MgDeviceManagementDeviceConfiguration -All | ForEach-Object {
    $profile = $_
    Get-MgDeviceManagementDeviceConfigurationAssignment -DeviceConfigurationId $profile.Id | ForEach-Object {
        [pscustomobject]@{
            Profile    = $profile.DisplayName
            TargetType = $_.Target.AdditionalProperties['@odata.type']
            GroupId    = $_.Target.AdditionalProperties['groupId']
        }
    }
} | Format-Table -AutoSize
```

**Safe by default:** Both snippets only read. Settings catalog profiles are a different Graph resource, so this list covers classic profiles only. Use the portal for the rest.

## How it fails

- Assignment filters hide devices silently. A filter that excludes a device is not an error, it just never shows up.
- Applying to *All users* and *All devices* with an exclude group is easy to misread. Test with one device.
- Dynamic groups can take a while to update. Do not test a change minutes after you edited the rule.
- A device in a user-targeted group and a device-targeted group can get both. Check both.

## Official Microsoft docs

- [Assign policies in Intune](https://learn.microsoft.com/en-us/intune/intune-service/configuration/device-profile-assign)
- [Filters for assignments](https://learn.microsoft.com/en-us/intune/intune-service/fundamentals/filters)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Intune & Autopilot Health Check (Self-serve)](https://ericbuilds.xyz/kits/health-check/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=intune-policy-not-applying). A read-only PowerShell check of Intune enrollment, Autopilot, compliance and updates. It writes an HTML report and changes nothing. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
A policy is assigned but not applied on some Windows devices. Teach me to decide whether it is
assignment, filter, conflict or timing. Ask me what I see in the device's configuration list first,
then walk the checks in order.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[A device stopped checking in to Intune](01-intune-device-not-syncing.md) | [Devices show Not compliant and nobody knows why](04-intune-compliance-not-compliant.md) | [Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md)

---

[Previous: Win32 app or script failed with no clear error](02-intune-win32-app-failed-no-error.md) | [Next: Devices show Not compliant and nobody knows why](04-intune-compliance-not-compliant.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

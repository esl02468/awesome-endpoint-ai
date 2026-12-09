# Topics

Every page uses the same layout: **problem, why it happens, fix steps, PowerShell snippet, how it fails, official Microsoft docs.** Read them in order, or jump to the one you need.

## Stage 1: Intune foundations

| # | Topic | Level | Platform |
|---|---|---|---|
| 01 | [A device stopped checking in to Intune](01-intune-device-not-syncing.md) | Beginner | Intune / Windows |
| 02 | [Win32 app or script failed with no clear error](02-intune-win32-app-failed-no-error.md) | Beginner | Intune / Windows |
| 03 | [A policy shows Assigned but the setting is not on the device](03-intune-policy-not-applying.md) | Beginner | Intune / Windows |
| 04 | [Devices show Not compliant and nobody knows why](04-intune-compliance-not-compliant.md) | Beginner | Intune / Windows |

## Stage 2: Autopilot

| # | Topic | Level | Platform |
|---|---|---|---|
| 05 | [Getting a device into Autopilot: the hardware hash](05-autopilot-hardware-hash.md) | Beginner | Autopilot / Windows |
| 06 | [Autopilot profile not assigned to a registered device](06-autopilot-profile-and-group-tags.md) | Intermediate | Autopilot / Windows |
| 07 | [Autopilot pre-checks: network, time, TPM and firmware](07-autopilot-prerequisites-network-tpm.md) | Beginner | Autopilot / Windows |
| 08 | [Autopilot hangs or times out on the Enrollment Status Page](08-autopilot-esp-timeout.md) | Intermediate | Autopilot / Windows |

## Stage 3: App packaging, SCCM and co-management

| # | Topic | Level | Platform |
|---|---|---|---|
| 09 | [Packaging a classic installer as an Intune Win32 app](09-win32-packaging-basics.md) | Beginner | Intune / Windows |
| 10 | [Detection rules that tell the truth](10-win32-detection-rules.md) | Intermediate | Intune / SCCM / Windows |
| 11 | [SCCM/MECM: applications, deployment types and detection methods](11-sccm-application-model.md) | Intermediate | SCCM / MECM |
| 12 | [SCCM client not reporting or not getting policy](12-sccm-client-health.md) | Intermediate | SCCM / MECM |
| 13 | [Co-management: who owns which workload](13-comanagement-workloads.md) | Intermediate | SCCM + Intune |

## Stage 4: Windows patching

| # | Topic | Level | Platform |
|---|---|---|---|
| 14 | [Windows Update rings in Intune without a surprise reboot](14-intune-update-rings.md) | Intermediate | Intune / Windows |
| 15 | [A Windows device will not install updates](15-windows-update-troubleshooting.md) | Intermediate | Windows |
| 16 | [SCCM software updates: sync, ADRs and deployments](16-sccm-software-update-sync.md) | Advanced | SCCM / MECM |

## Stage 5: PowerShell and automation

| # | Topic | Level | Platform |
|---|---|---|---|
| 17 | [PowerShell + Microsoft Graph: your first Intune report](17-powershell-graph-reporting.md) | Beginner | PowerShell / Graph |
| 18 | [Writing PowerShell you can safely run on real devices](18-powershell-safe-scripting.md) | Intermediate | PowerShell |
| 19 | [Intune Remediations: detect, then fix, then prove](19-powershell-remediations.md) | Advanced | Intune / PowerShell |
| 20 | [Macs: is it enrolled, and in which MDM?](20-macos-intune-and-jamf-enrollment.md) | Intermediate | macOS / Intune / Jamf |

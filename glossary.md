# Glossary

52 terms used across the topics. Alphabetical.

| Term | Meaning |
|---|---|
| **-WhatIf** | A PowerShell switch that shows what a command would do without doing it, when the command supports it. |
| **ADE (Automated Device Enrollment)** | Apple's program for enrolling company Macs, iPhones and iPads automatically at first boot. Formerly DEP. |
| **ADR (Automatic Deployment Rule)** | A Configuration Manager rule that selects software updates on a schedule and creates a deployment for them. |
| **AppWorkload.log** | An Intune Management Extension log with the detail of Win32 app download, install and detection on a device. |
| **Assignment filter** | An Intune rule that includes or excludes devices from an assignment based on device properties such as OS version or model. |
| **Autopatch (Windows Autopatch)** | A Microsoft service that manages Windows quality and feature updates in rings for you, built on Intune. |
| **Autopilot** | The set of Windows features that registers a device with a company's tenant and finishes setup automatically at first sign-in. |
| **Autopilot profile** | The settings that define the out-of-box experience: deployment mode, join type, naming, which pages to skip. |
| **Boundary group** | In Configuration Manager, a set of network locations that tells clients which site systems (management point, distribution point) to use. |
| **CCM logs** | The client log folder for Configuration Manager, usually `C:\Windows\CCM\Logs`. |
| **Cloud management gateway (CMG)** | A Configuration Manager role in Azure that lets internet-based clients talk to the site. |
| **CMTrace** | A log viewer that formats and highlights Configuration Manager and Intune logs. |
| **Co-management** | Running Configuration Manager and Intune together, with each owning chosen workloads. |
| **Compliance policy** | Intune rules a device must meet (for example BitLocker on, minimum OS) to be marked compliant. |
| **Conditional Access** | Entra ID policies that decide whether to allow access to a resource based on signals such as device compliance. |
| **Configuration profile** | An Intune policy that sets device settings. Classic profiles and settings catalog profiles are different resource types. |
| **Content Prep Tool** | Microsoft's tool (`IntuneWinAppUtil.exe`) that wraps an installer into an `.intunewin` package. |
| **Deployment type** | In Configuration Manager, the part of an application that says how to install it, detect it and when it applies. |
| **Detection rule** | The test that tells Intune or Configuration Manager whether an app is already installed. |
| **Device Compliance state** | The result of evaluating a device against its compliance policies: compliant, noncompliant, in grace period, unknown. |
| **dsregcmd** | A built-in Windows command (`dsregcmd /status`) that shows a device's Entra join and MDM state. |
| **Dynamic group** | An Entra ID group whose membership is calculated from a rule. |
| **Enrollment Status Page (ESP)** | The progress screen during Autopilot that holds the user until required apps and policies finish or time out. |
| **Entra hybrid join** | A device joined to on-premises Active Directory and registered in Entra ID. |
| **Entra ID** | Microsoft's cloud identity service, formerly Azure Active Directory. |
| **Graph (Microsoft Graph)** | Microsoft's API for cloud data, including Intune. Graph PowerShell is a module that calls it. |
| **Group tag** | A label on an Autopilot device record, often used by a dynamic group to assign a profile. |
| **Hardware hash** | A long identifier built from a device's hardware that Autopilot uses to recognise it. |
| **Idempotent** | Safe to run more than once. Running it twice leaves the same result as running it once. |
| **IME (Intune Management Extension)** | The agent on Windows that installs Win32 apps and runs scripts and Remediations. |
| **Intune** | Microsoft's cloud service for managing devices, apps and policies. |
| **Jamf Pro** | A third-party MDM for Apple devices. |
| **Management point** | A Configuration Manager site system that clients contact for policy and to report data. |
| **MDM (Mobile Device Management)** | The protocol and service model for managing devices over the network. Intune and Jamf Pro are MDMs. |
| **MECM / ConfigMgr / SCCM** | Microsoft Endpoint Configuration Manager, previously System Center Configuration Manager. The product is the same. |
| **Pilot group** | A small, representative set of devices or users that gets a change first. |
| **Pre-provisioning** | An Autopilot mode where IT or a partner does the technical part of setup before the device reaches the user. |
| **Remediations** | Intune feature that runs a detection script and, if it fails, a remediation script on a schedule. |
| **Return code** | The exit code of an installer. Intune maps codes to success, reboot, retry or failure. |
| **Self-deploying mode** | An Autopilot mode with no user sign-in, used for shared devices and kiosks. It needs TPM attestation. |
| **Settings catalog** | The newer Intune profile type that exposes thousands of settings in one searchable list. |
| **ShouldProcess** | The PowerShell mechanism behind `-WhatIf` and `-Confirm`. |
| **Software update point (SUP)** | A Configuration Manager role that syncs the update catalog from Microsoft. |
| **Supersedence** | The relationship that says a newer version of an app or update replaces an older one. |
| **SYSTEM context** | The local account most management agents run as. Scripts can behave differently here than when you run them as yourself. |
| **Task sequence** | A Configuration Manager series of steps, usually to deploy an operating system. |
| **TPM (Trusted Platform Module)** | A hardware chip that stores keys and proves a device's identity. Needed for some Autopilot modes. |
| **Update ring** | An Intune policy that sets deferrals, deadlines and restart behaviour for a group of Windows devices. |
| **User-driven mode** | The common Autopilot mode where a user signs in and the device is set up for them. |
| **Workload (co-management)** | A group of management functions (such as compliance policies or app deployment) that either Configuration Manager or Intune owns. |
| **WSUS** | Windows Server Update Services. Configuration Manager uses it underneath to sync updates. |
| **WUfB (Windows Update for Business)** | Policies for controlling Windows updates directly from Microsoft's cloud, as used by Intune update rings. |

---

<sub>CC BY 4.0.</sub>

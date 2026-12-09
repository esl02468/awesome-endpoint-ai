# 07. Autopilot pre-checks: network, time, TPM and firmware

> Half of failed pilots die on the same four prerequisites.

| Stage | Level | Platform | Time |
|---|---|---|---|
| Stage 2: Autopilot | Beginner | Autopilot / Windows | about 25 min |

## The problem

Autopilot fails early: the device never finds its profile, shows a generic error, or cannot attest the TPM. The same model works at the office and fails at home.

## Why it happens

Autopilot needs reachable cloud endpoints, a correct clock, a working TPM 2.0 for self-deploying and pre-provisioning modes, and a recent OS build. Firewalls, TLS inspection and captive portals break the first. Bad time or a stale BIOS breaks the others.

## Fix steps

1. Confirm the OS build supports the Autopilot scenario you chose.
2. Check TPM presence and readiness, and Secure Boot state.
3. Check the clock. A large skew breaks token validation.
4. Test outbound TCP 443 to the key Autopilot and Entra endpoints from the actual network.
5. If a proxy or TLS inspection is in play, make sure these endpoints are exempt as Microsoft documents.
6. Write down the result per site, so a failure on a new site can be compared to a known-good one.

## PowerShell snippet

**Run the basic pre-flight checks on a device (read-only)**

```powershell
# Run on the device. Reads only; makes a few outbound connection tests.
$os  = Get-CimInstance Win32_OperatingSystem
$tpm = Get-Tpm
"OS build        : $($os.Caption) $($os.Version)"
"TPM present     : $($tpm.TpmPresent)  Ready: $($tpm.TpmReady)"
try   { "Secure Boot    : $(Confirm-SecureBootUEFI)" }
catch { 'Secure Boot    : not available (legacy BIOS or not elevated)' }
"Local time      : $(Get-Date -Format o)"

$hosts = 'ztd.dds.microsoft.com','login.microsoftonline.com','enterpriseregistration.windows.net','manage.microsoft.com'
foreach ($h in $hosts) {
    $r = Test-NetConnection -ComputerName $h -Port 443 -WarningAction SilentlyContinue
    '{0,-38} 443 reachable: {1}' -f $h, $r.TcpTestSucceeded
}
```

**Safe by default:** Read-only. The connection tests send only a TCP handshake, no data.

## How it fails

- `Test-NetConnection` proves TCP, not that a TLS-inspecting proxy lets the real request through.
- A reachable endpoint list today may grow. Use Microsoft's current list, not a copy from a blog.
- `Confirm-SecureBootUEFI` throws on legacy BIOS. That is an answer, not a bug in the script.
- A good result on the office LAN says nothing about a home network.

## Official Microsoft docs

- [Autopilot requirements](https://learn.microsoft.com/en-us/autopilot/requirements)
- [Network requirements for Autopilot](https://learn.microsoft.com/en-us/autopilot/requirements?tabs=networking)

## Go further

- **Free:** [Endpoint fixes list](https://ericbuilds.xyz/fixes/) (plain-text checks you can also paste into an AI: [`llms.txt`](https://ericbuilds.xyz/fixes/llms.txt)).
- **Optional paid kit:** [Windows Autopilot Quick-Start Kit (early access)](https://ericbuilds.xyz/kits/autopilot-quick-start/?utm_source=github&utm_medium=awesome-endpoint-ai&utm_campaign=autopilot-prerequisites-network-tpm). Readiness check, hash collector, profile templates and a pilot checklist for a first user-driven Autopilot deployment. This repo is complete without it.

## Ask your AI tutor

<details><summary>Copy this prompt</summary>

```text
Build me a one-page Autopilot pre-flight for a site with a proxy and TLS inspection. List what to
ask the network team, what to test on a pilot device, and what a pass looks like. Cite Microsoft
Learn for the endpoint requirements.
```

</details>

Remove tenant names, user names and device names from anything you paste into an AI.

## Related

[Getting a device into Autopilot: the hardware hash](05-autopilot-hardware-hash.md) | [Autopilot hangs or times out on the Enrollment Status Page](08-autopilot-esp-timeout.md) | [Autopilot profile not assigned to a registered device](06-autopilot-profile-and-group-tags.md)

---

[Previous: Autopilot profile not assigned to a registered device](06-autopilot-profile-and-group-tags.md) | [Next: Autopilot hangs or times out on the Enrollment Status Page](08-autopilot-esp-timeout.md)

<sub>Educational content. Test in a lab first. Not affiliated with or endorsed by Microsoft. See [DISCLAIMER](../DISCLAIMER.md). Content CC BY 4.0, code MIT.</sub>

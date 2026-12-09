# Autopilot pre-flight checklist

Run this before the first real user-driven Autopilot deployment, and again when you add a site or a hardware model. Related topics: [Getting a device into Autopilot: the hardware hash](../topics/05-autopilot-hardware-hash.md), [Autopilot profile not assigned to a registered device](../topics/06-autopilot-profile-and-group-tags.md), [Autopilot pre-checks: network, time, TPM and firmware](../topics/07-autopilot-prerequisites-network-tpm.md), [Autopilot hangs or times out on the Enrollment Status Page](../topics/08-autopilot-esp-timeout.md).

## Tenant and licensing

- [ ] Users have a license that includes Intune and Entra ID P1 (or the equivalent you use).
- [ ] MDM user scope in Entra ID includes the pilot users.
- [ ] Automatic enrollment settings checked for the pilot scope.
- [ ] Company branding is set, so users recognize the sign-in page.

## Devices

- [ ] Registration method decided: vendor/reseller, or hash import. Owner named.
- [ ] Pilot devices registered and show a profile status of Assigned.
- [ ] Group tags follow the written scheme. No trailing spaces.
- [ ] BIOS/UEFI current, TPM 2.0 present and enabled, Secure Boot on (where your scenario needs it).

## Network

- [ ] Required Autopilot, Entra and Intune endpoints reachable on 443 from the pilot site (Microsoft's current list).
- [ ] No TLS inspection on the endpoints Microsoft says to exempt.
- [ ] Time sync works. Clock is correct at OOBE.
- [ ] A fallback path exists for devices at home (internet only, no VPN).

## Profile and ESP

- [ ] One deployment profile per device. No overlapping group assignments.
- [ ] ESP: only truly required apps block. Timeout set on purpose.
- [ ] Required apps have tested detection rules on a clean device.
- [ ] Device naming template tested.

## Apps and policies

- [ ] Every blocking app installed cleanly on a clean VM as SYSTEM.
- [ ] Compliance and security baselines assigned to the right scope.
- [ ] Conditional Access grace period considered for the first sign-in.

## Pilot run

- [ ] Three devices: Ethernet, Wi-Fi, one off-site.
- [ ] Timings recorded for each phase.
- [ ] Failure path tested once: you know where the logs are.
- [ ] Support team knows the process and the rollback (reset device, remove registration).

## Go / no-go

- [ ] Pilot success criteria written down before the run (for example, 3 of 3 reach desktop with all required apps).
- [ ] Decision recorded with date and owner.

---

<sub>Educational content, CC BY 4.0. Adapt it to your environment and change process. See [DISCLAIMER](../DISCLAIMER.md).</sub>

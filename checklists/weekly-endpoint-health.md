# Weekly endpoint health review

Thirty minutes a week. Related topics: [A device stopped checking in to Intune](../topics/01-intune-device-not-syncing.md), [Devices show Not compliant and nobody knows why](../topics/04-intune-compliance-not-compliant.md), [PowerShell + Microsoft Graph: your first Intune report](../topics/17-powershell-graph-reporting.md).

## Check-in and enrollment

- [ ] Devices not seen for 3 or more days, listed and sorted. Stale ones queued for cleanup.
- [ ] New enrollments reviewed for anything odd (wrong owner, wrong platform).
- [ ] Duplicate device records reviewed.

## Compliance

- [ ] Non-compliant count and the top failing settings.
- [ ] Any new rule since last week and its effect.
- [ ] Conditional Access sign-in failures related to compliance.

## Apps and policies

- [ ] Failed installs for the top apps, with the failing stage.
- [ ] Profile errors and conflicts.
- [ ] Pending or expiring certificates, tokens and connectors (Apple, Autopilot, NDES).

## Updates

- [ ] Update compliance by ring.
- [ ] Devices stuck for more than one cycle, with reasons.

## Autopilot

- [ ] Registered devices without a profile.
- [ ] Recent Autopilot deployments: pass or fail, and where they failed.

## Write it down

- [ ] Three numbers for the week: devices stale, devices non-compliant, devices behind on updates.
- [ ] One thing to fix before next week.

---

<sub>Educational content, CC BY 4.0. Adapt it to your environment and change process. See [DISCLAIMER](../DISCLAIMER.md).</sub>

# Intune policy change checklist

For any change that touches many devices: a new profile, a changed assignment, a new compliance rule, a Conditional Access dependency. Related topics: [A policy shows Assigned but the setting is not on the device](../topics/03-intune-policy-not-applying.md), [Devices show Not compliant and nobody knows why](../topics/04-intune-compliance-not-compliant.md).

## Plan

- [ ] Change described in one sentence, with a reason.
- [ ] Blast radius known: which groups, how many devices, which platforms.
- [ ] Conflicts checked: other profiles, GPO, ConfigMgr baselines.
- [ ] Rollback written down before you start.

## Test

- [ ] Applied to a pilot group with at least one device of each type.
- [ ] Setting verified on the device, not only in the portal.
- [ ] Compliance and Conditional Access impact checked.

## Roll out

- [ ] Widened in steps with a pause between each.
- [ ] Users and helpdesk informed.
- [ ] Time of change recorded.

## Close

- [ ] Result recorded: worked, partly worked, rolled back.
- [ ] Documentation updated.
- [ ] Follow-up tasks created, with owners.

---

<sub>Educational content, CC BY 4.0. Adapt it to your environment and change process. See [DISCLAIMER](../DISCLAIMER.md).</sub>

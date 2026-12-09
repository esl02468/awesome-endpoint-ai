# Windows patching runbook

A monthly runbook for either Intune update rings or Configuration Manager patching. Related topics: [Windows Update rings in Intune without a surprise reboot](../topics/14-intune-update-rings.md), [A Windows device will not install updates](../topics/15-windows-update-troubleshooting.md), [SCCM software updates: sync, ADRs and deployments](../topics/16-sccm-software-update-sync.md).

## Before patch week

- [ ] Rings and groups reviewed. No overlap. Membership current.
- [ ] Pilot ring has real users, not only IT.
- [ ] Known-problem list read (Microsoft release health and your own notes).
- [ ] Maintenance windows and restart deadlines confirmed and communicated.
- [ ] Rollback or pause option located (pause rings, hold deployment, decline an update).

## Ring 0: test

- [ ] Updates reach the test ring.
- [ ] Smoke tests run: sign-in, VPN, line-of-business apps, printing, security tooling.
- [ ] Result recorded with date and owner.

## Ring 1: early

- [ ] Update compliance checked after the deferral period.
- [ ] Helpdesk ticket volume compared with a normal week.
- [ ] Any failed device investigated (disk, pending reboot, services, policy source).

## Ring 2: broad

- [ ] Go decision made explicitly by a named person.
- [ ] Restart deadlines and grace period suit working hours.
- [ ] Stuck devices listed with a reason for each.

## After

- [ ] Compliance percentage recorded for each ring.
- [ ] Exceptions list reviewed. Each has an owner and an end date.
- [ ] Notes added for the next month: what surprised us, what to change.
- [ ] Old/superseded updates and stale deployments cleaned up.

## If something goes wrong

- [ ] Pause the affected ring or deployment first. Investigate second.
- [ ] Collect evidence from one affected and one healthy device.
- [ ] Tell users what to expect and when.
- [ ] Write the incident in your change log.

---

<sub>Educational content, CC BY 4.0. Adapt it to your environment and change process. See [DISCLAIMER](../DISCLAIMER.md).</sub>

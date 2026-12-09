# Win32 app release checklist

For every app you ship through Intune. Related topics: [Packaging a classic installer as an Intune Win32 app](../topics/09-win32-packaging-basics.md), [Detection rules that tell the truth](../topics/10-win32-detection-rules.md), [Win32 app or script failed with no clear error](../topics/02-intune-win32-app-failed-no-error.md).

## Package

- [ ] Source folder contains everything the installer needs.
- [ ] Silent install command tested in a clean VM, as SYSTEM.
- [ ] Uninstall command tested.
- [ ] Return codes mapped (success, soft reboot, hard reboot, retry, failure).
- [ ] Dependencies packaged or declared.

## Detect

- [ ] Detection rule checks the version, not only presence.
- [ ] Tested: clean VM (not detected), installed (detected), uninstalled (not detected).
- [ ] Script detection: exit 0 plus output means detected; silent on failure.
- [ ] Bitness setting matches the script.

## Assign

- [ ] Pilot group first, as available, then required.
- [ ] Requirements rule set (OS version, architecture) where needed.
- [ ] Assignment filters tested. No accidental exclusion.
- [ ] Supersedence and update behaviour decided before version 2.

## Watch

- [ ] Install status read after 24 hours: success, failed, pending.
- [ ] One failed device's logs read, not guessed.
- [ ] Helpdesk told what changed.

## Record

- [ ] App owner, source, version, detection logic and rollback note saved with the app.
- [ ] Review date set for the next version.

---

<sub>Educational content, CC BY 4.0. Adapt it to your environment and change process. See [DISCLAIMER](../DISCLAIMER.md).</sub>

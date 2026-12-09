# AI assistant safety checklist

Use this every time you ask an AI to help with real devices, real logs or real scripts.

## Before you paste

- [ ] Remove tenant names and IDs, domain names, user names, device names, serial numbers, IP addresses and anything that looks like a key or token.
- [ ] Never paste passwords, client secrets, certificates, recovery keys, MAK/KMS keys or API tokens. If you did, rotate them.
- [ ] Prefer pasting the *shape* of the problem (error text, event IDs) to pasting a whole log.

## Before you run

- [ ] Does every cmdlet exist? Check with `Get-Command` and `Get-Help`, and the Microsoft Learn page.
- [ ] Is it read-only? If not, does it support `-WhatIf`? Run with `-WhatIf` first.
- [ ] What is the smallest scope you can run it on? One device, one test group.
- [ ] Do you understand every line? If not, ask the AI to explain it line by line.

## Before you trust

- [ ] Does the explanation match Microsoft's documentation? Open the link.
- [ ] Ask the AI how the answer could be wrong. Ask for the failure case.
- [ ] If the AI sounds certain about a registry key, log name or Graph property you have never seen, verify it on a lab device.

## After

- [ ] Record what you changed, where and why.
- [ ] Keep the final script in source control with a note about what was tested.
- [ ] Never schedule an AI-written script unattended until it has run clean in a pilot.

---

<sub>Educational content, CC BY 4.0. Adapt it to your environment and change process. See [DISCLAIMER](../DISCLAIMER.md).</sub>

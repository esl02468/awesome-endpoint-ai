# Prompt library

30 prompts. Replace the [brackets], remove anything sensitive from what you paste, and read the answer critically. Verify commands against the Microsoft Learn link on each topic page.

Rules of thumb: give the AI your level and your constraints, ask for read-only checks first, and ask how the answer could be wrong. See the [AI safety checklist](../checklists/ai-assistant-safety.md).

## Learn and quiz

**1.**

```text
Act as my Intune tutor using this repo's CLAUDE.md. I am a [beginner/intermediate/advanced] admin
with [X] years of Windows experience. Ask me three questions one at a time to learn my level, then
suggest where to start.
```

**2.**

```text
Quiz me on topic [NN]. Ask one question at a time, wait for my answer, and tell me what I got wrong
and why. Finish with a score and one thing to review.
```

**3.**

```text
Explain how a Windows device checks in with Intune, step by step, with the names of the services and
logs involved. Then ask me to explain it back.
```

**4.**

```text
I know SCCM well and Intune poorly. Map each SCCM concept I name to its Intune equivalent, and tell
me where the mapping breaks.
```

**5.**

```text
Make me a one-hour lab exercise for topic [NN] that I can do in a test tenant. Include what I should
see when it works.
```

**6.**

```text
Role-play a user whose Autopilot deployment stopped at the Enrollment Status Page. Make me ask the
right questions before I touch anything.
```

## Read logs and evidence

**7.**

```text
Here are lines from the Intune Management Extension log (sanitised). Which stage failed: download,
install or detection? Which lines prove it?
```

**8.**

```text
Here is the output of `dsregcmd /status` (sanitised). Explain every field that matters for Intune
enrollment and tell me what looks wrong.
```

**9.**

```text
Here are Autopilot and MDM event log lines. Build a timeline and tell me the most likely cause. Say
how confident you are and what would change your mind.
```

**10.**

```text
Here are ConfigMgr client log lines from [log name]. Explain what the client was doing, and the
first line that shows a failure.
```

**11.**

```text
Here is a Windows Update client event log excerpt. List the error codes, what each means, and the
read-only checks to run next.
```

## Design and plan

**12.**

```text
Design update rings for [N] devices with these constraints: [list]. Give ring names, population
sizes, deferrals, deadlines and grace periods. Say how I would know a ring is safe to widen.
```

**13.**

```text
Build a co-management workload table for my environment: [describe]. Give an order of moves, a pilot
for each, how to verify each, and a rollback.
```

**14.**

```text
Write a pilot plan for rolling out [app/policy] to [N] devices. Include success criteria, a rollback
and what to tell users.
```

**15.**

```text
Propose a group-tag and dynamic-group scheme for Autopilot with these device types: [list]. Show the
rule syntax and the failure modes.
```

**16.**

```text
Draft the Autopilot pre-flight checklist for a new site with a proxy and TLS inspection. List what
to ask the network team.
```

## Scripts and automation

**17.**

```text
Review this PowerShell script for safety. Does it support -WhatIf? What happens with empty or wrong
input? What does a mid-run failure leave behind? Then rewrite it with SupportsShouldProcess,
validation and try/catch.
```

**18.**

```text
Turn this one-off script into a function with parameters, help text, -WhatIf and logging. Do not add
any new behaviour.
```

**19.**

```text
Write a read-only Microsoft Graph PowerShell script that lists [thing] with the least-privilege
scope. Name the scope, the cmdlet and the Microsoft Learn page that documents them.
```

**20.**

```text
Explain each line of this script to me. Mark anything that changes state, and anything that depends
on being run as SYSTEM vs a user.
```

**21.**

```text
Write an Intune Remediation pair (detect, remediate) for [problem]. Detection must be read-only.
Remediation must be idempotent and use -WhatIf while testing.
```

**22.**

```text
Convert this script to run safely at scale: add a pilot switch, a throttle, and a clear exit code
convention.
```

## Documentation and handover

**23.**

```text
Turn my notes on [problem] into a one-page runbook with: symptoms, checks in order, fixes,
verification and escalation. Keep it plain and short.
```

**24.**

```text
Summarise this change for a change record: what, why, scope, risk, test, rollback.
```

**25.**

```text
Turn this incident timeline into a short post-incident note: what happened, what we changed, how we
will know next time.
```

**26.**

```text
Create a handover document for [system/process] with where the logs are, who owns what, and the
three things that usually break.
```

## Check the AI itself

**27.**

```text
List every assumption you made in your last answer. For each, tell me how to verify it and where in
Microsoft Learn.
```

**28.**

```text
How could your last answer be wrong or out of date? Which parts depend on the product version?
```

**29.**

```text
Which commands in your answer change state? Mark them and give me the -WhatIf or read-only
alternative.
```

**30.**

```text
Find the Microsoft Learn page for each cmdlet and setting you named, and tell me if you are not sure
a page exists.
```

---

<sub>CC BY 4.0. Use and adapt freely, with credit.</sub>

# Contributing

Thanks for helping. This repo stays useful by being accurate, so the bar is: **verified, safe, original.**

## What we want

- Corrections: a wrong command, an outdated portal path, a dead link.
- New topic pages that use the [fixed layout](topics/README.md): problem, why it happens, fix steps, PowerShell snippet, how it fails, official Microsoft docs link.
- Better checklists, prompts and glossary entries.

## Rules

1. **Cite a Microsoft source** (learn.microsoft.com) for every claim about product behaviour. Open the link before you add it.
2. **Include a "How it fails" section** with at least three real traps.
3. **Snippets are read-only or `-WhatIf` by default.** State-changing commands must support `-WhatIf` and be shown with it.
4. **Snippets must parse.** Run `pwsh ./scripts/Test-Snippets.ps1`.
5. **No secrets, tenant IDs, real user or device names, or personal data.** Use obvious placeholders.
6. **No affiliate or referral links.** No "guaranteed" or income claims.
7. **Original writing only.** Do not copy text from other sites or repositories.
8. **Licensing.** By contributing you agree your code is MIT and your written content is CC BY 4.0.

## Process

Open an issue first for a new topic. For fixes, send a PR with the page, what changed and the Microsoft source.

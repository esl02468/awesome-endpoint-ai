---
description: Review a PowerShell script for safety
argument-hint: <file>
---
Review "$ARGUMENTS" for safety on real devices. Check: SupportsShouldProcess and -WhatIf, input validation, error handling, hard-coded secrets or tenant data, assumptions about SYSTEM vs user context and 32 vs 64-bit, and what a failure halfway leaves behind. Give a verdict (pass / fix / reject) with specific line numbers. Do not run the script.

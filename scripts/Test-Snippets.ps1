<#
.SYNOPSIS
    Parses every ```powershell block in the repo's Markdown files and fails on syntax errors.
.DESCRIPTION
    Read-only. Nothing is executed. Also warns when a block contains a state-changing verb
    (Remove-, Set-, Stop-, Restart-, Sync-, Export-, New-, Install-) without a -WhatIf or ShouldProcess guard.
.EXAMPLE
    pwsh ./scripts/Test-Snippets.ps1
#>
[CmdletBinding()]
param(
    [string]$Root = (Join-Path $PSScriptRoot '..')
)

$failures = 0
$warnings = 0
$blocks   = 0
$pattern  = '(?ms)^```powershell\r?\n(.*?)^```'
$risky    = '\b(Remove|Set|Stop|Restart|Sync|Export|New|Install)-[A-Za-z]+'

Get-ChildItem -Path $Root -Filter '*.md' -Recurse -File |
    Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } |
    ForEach-Object {
        $file = $_
        $text = Get-Content -LiteralPath $file.FullName -Raw
        foreach ($m in [regex]::Matches($text, $pattern)) {
            $blocks++
            $code   = $m.Groups[1].Value
            $errors = $null
            [void][System.Management.Automation.Language.Parser]::ParseInput($code, [ref]$null, [ref]$errors)
            if ($errors.Count -gt 0) {
                $failures++
                Write-Host "SYNTAX ERROR in $($file.Name):" -ForegroundColor Red
                $errors | ForEach-Object { Write-Host "  line $($_.Extent.StartLineNumber): $($_.Message)" }
            }
            elseif (($code -split "`n" | Where-Object { $_ -notmatch '^\s*#' }) -join "`n" -match $risky -and $code -notmatch '-WhatIf|ShouldProcess|SupportsShouldProcess') {
                $warnings++
                Write-Host "WARN (state-changing verb without -WhatIf) in $($file.Name)" -ForegroundColor Yellow
            }
        }
    }

Write-Host "Checked $blocks PowerShell blocks. Syntax errors: $failures. Warnings: $warnings."
if ($failures -gt 0) { exit 1 }

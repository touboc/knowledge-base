<#
  make-obsidian-kb.ps1
  Creates the Obsidian knowledge base folders, example notes,
  the Ticket Dashboard, and ticket notes.

  Usage (run in the folder that holds this script):
    powershell -ExecutionPolicy Bypass -File .\make-obsidian-kb.ps1
    powershell -ExecutionPolicy Bypass -File .\make-obsidian-kb.ps1 -Base "D:\MyVault" -Force

  Existing files are skipped unless -Force is given.
#>
param(
    [string]$Base = "C:\My\ClaudeFileSystem\Obsidian-Knowledge-Base",
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function New-KbFolder {
    param([string]$RelPath)
    $full = Join-Path $Base $RelPath
    if (Test-Path $full) {
        Write-Host "[skip] folder  $RelPath"
    } else {
        New-Item -ItemType Directory -Path $full | Out-Null
        Write-Host "[new ] folder  $RelPath"
    }
}

function New-KbNote {
    param([string]$RelPath, [string]$Content)
    $full = Join-Path $Base $RelPath
    if ((Test-Path $full) -and -not $Force) {
        Write-Host "[skip] note    $RelPath (exists; use -Force to overwrite)"
        return
    }
    [System.IO.File]::WriteAllText($full, $Content, $utf8NoBom)
    Write-Host "[new ] note    $RelPath"
}

function New-Ticket {
    param(
        [string]$Id,
        [string]$Title,
        [string]$Status = "todo",
        [string]$Priority = "medium",
        [string]$Due,
        [string]$Body,
        [string]$Link
    )
    $fileName = "$Id $Title" -replace '[\\/:*?"<>|]', ''
    $content = @"
---
status: $Status
priority: $Priority
due: $Due
---

# $Id $Title

$Body

Related: [[$Link]]
"@
    New-KbNote -RelPath "05-Tickets\$fileName.md" -Content $content
}

# ---- 1. Folders ----
Write-Host "Base: $Base"
New-Item -ItemType Directory -Force -Path $Base | Out-Null

foreach ($d in "00-Inbox", "01-Projects", "02-Knowledge", "03-Resources", "04-Journal", "05-Tickets") {
    New-KbFolder $d
}

# ---- 2. Example knowledge notes ----
New-KbNote -RelPath "02-Knowledge\Git Stash.md" -Content @'
# Git Stash

Stash temporarily saves uncommitted changes.

Use `git stash` to save your work, and `git stash pop` to restore it.

Related: [[Git Workflow]]
'@

New-KbNote -RelPath "02-Knowledge\Git Workflow.md" -Content @'
# Git Workflow

When switching branches temporarily, use [[Git Stash]] to save your current work.
'@

New-KbNote -RelPath "02-Knowledge\Printf Debugging.md" -Content @'
# Printf Debugging

Insert print statements at key points to see variable values and program flow.

Useful for legacy code where a debugger is hard to set up.

Related: [[C Legacy Code Reading]]
'@

New-KbNote -RelPath "01-Projects\C Legacy Code Reading.md" -Content @'
# C Legacy Code Reading

Project: understand a set of C programs (more than ten independent Linux processes) and add new features.

Debugging approach: [[Printf Debugging]]
'@

# ---- 3. Ticket Dashboard (Dataview) ----
New-KbNote -RelPath "Ticket Dashboard.md" -Content @'
# Ticket Dashboard

All tickets, sorted by due date.

```dataview
TABLE status, priority, due
FROM "05-Tickets"
SORT due ASC
```
'@

# ---- 4. Tickets ----
# To add a ticket, copy one of these lines and change the values.
New-Ticket -Id "TK-001" -Title "Fix printf output" -Status "todo" -Priority "high" -Due "2026-12-20" -Body "Fix the wrong output format in print_and_bar_message in demo.py." -Link "Printf Debugging"

New-Ticket -Id "TK-002" -Title "Update Copilot notes" -Status "doing" -Priority "medium" -Due "2026-12-25" -Body "Write down how to use # in Copilot Chat to reference context, and save it to the knowledge base." -Link "Git Workflow"

Write-Host ""
Write-Host "Done. Open this folder in Obsidian: $Base"

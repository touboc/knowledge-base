# Knowledge Base — Index

## How to use this KB (for agents)
1. Read this index first. Pick notes by their descriptions; open only those.
2. To answer a question, prefer opening 1–3 specific notes over scanning everything.
3. Cite the note `id` when you use information from it.

## How to update this KB (for agents)
- New idea → create a new note (atomic). Same idea changed → edit the note in place and bump `updated`.
- Any create / rename / delete MUST update this registry and the topic's `_topic.md` in the same change.
- Use only tags from the controlled vocabulary below; add a new tag here before using it.

## Controlled tags
`git`, `c`, `obsidian`, `ticket`, `codegraph`, `mcp`, `life`, `ai`

## Registry
### ai
- `20261214-c-unit-test-with-ai-agent` — **AI Agent 做 C 语言单体测试的四点心得** — [topics/ai/c-unit-test-with-ai-agent.md](topics/ai/c-unit-test-with-ai-agent.md) — Four lessons on using an AI agent for GDB-based unit tests in C (small runnable example first, loop automation, easy-to-hard end conditions, version control), plus a loop round limit and per-round log files.
- `20261214-c-unit-test-with-ai-agent-en` — **Four Lessons on Using an AI Agent for C Unit Tests** — [topics/ai/c-unit-test-with-ai-agent-en.md](topics/ai/c-unit-test-with-ai-agent-en.md) — English version of the lessons on using an AI agent for GDB-based C unit tests, with the loop round limit and per-round log files.
- `20261220-planning-with-files-learning` — **planning-with-files skill 学习笔记** — [topics/ai/planning-with-files-learning.md](topics/ai/planning-with-files-learning.md) — How the planning-with-files skill keeps AI agents on track with three Markdown files, its Plan/Work/Save flow, init and check scripts, optional features, and limits on the desktop and free plan.

### codegraph
- `20261213-codegraph-install` — **Install CodeGraph and initialize a project** — [topics/codegraph/install-and-init.md](topics/codegraph/install-and-init.md) — How to install the CodeGraph CLI on Windows and build a project's code graph with codegraph init.
- `20261213-codegraph-copilot-vscode` — **Configure CodeGraph for GitHub Copilot in VS Code** — [topics/codegraph/copilot-vscode.md](topics/codegraph/copilot-vscode.md) — How to connect CodeGraph to GitHub Copilot in VS Code as an MCP server, automatically or by hand.
- `20261213-codegraph-claude-desktop` — **Configure CodeGraph for Claude Desktop** — [topics/codegraph/claude-desktop.md](topics/codegraph/claude-desktop.md) — How to add CodeGraph to Claude Desktop by editing claude_desktop_config.json, including the full-path fix for Windows.
- `20261213-codegraph-disable-old-config` — **Disable an old MCP server in claude_desktop_config.json** — [topics/codegraph/disable-old-config.md](topics/codegraph/disable-old-config.md) — Why JSON comments do not work in claude_desktop_config.json, and how to turn off an old MCP server by removing its block and keeping a backup.
- `20261213-codegraph-known-limits` — **CodeGraph known limits** — [topics/codegraph/known-limits.md](topics/codegraph/known-limits.md) — What CodeGraph does not find or may trim, such as #define macros, so you know when to read source files directly.
- `20261213-codegraph-setup-zh` — **CodeGraph MCP 配置指南（中文）** — [topics/codegraph/setup-guide-zh.md](topics/codegraph/setup-guide-zh.md) — Chinese summary of installing CodeGraph and connecting it to GitHub Copilot in VS Code and Claude Desktop.

### general
- `20261206-about-this-kb` — **About this knowledge base** — [topics/general/about-this-kb.md](topics/general/about-this-kb.md) — What this KB is, how it is laid out, and how to add notes to it.

### git
- `20261206-undo-last-commit` — **Undo the last git commit** — [topics/git/undo-last-commit.md](topics/git/undo-last-commit.md) — How to undo the most recent git commit, keeping or discarding its changes, and when not to.

### knowledge
- `20261213-obsidian-kb-setup` — **Setting up a personal knowledge base in Obsidian** — [topics/knowledge/obsidian-kb-setup.md](topics/knowledge/obsidian-kb-setup.md) — Folder layout, bidirectional links, tickets and Dataview dashboards for a personal knowledge base in Obsidian.
- `20261213-git-stash` — **Git Stash** — [topics/knowledge/git-stash.md](topics/knowledge/git-stash.md) — What git stash does and how to use it to save and restore uncommitted changes.
- `20261213-git-workflow` — **Git Workflow** — [topics/knowledge/git-workflow.md](topics/knowledge/git-workflow.md) — How to handle a temporary branch switch in git without losing uncommitted work.
- `20261213-printf-debugging` — **Printf Debugging** — [topics/knowledge/printf-debugging.md](topics/knowledge/printf-debugging.md) — Debugging by inserting print statements, useful when a debugger is hard to set up, such as in legacy C code.
- `20261213-c-legacy-code-reading` — **C Legacy Code Reading** — [topics/knowledge/c-legacy-code-reading.md](topics/knowledge/c-legacy-code-reading.md) — Project note for understanding a set of C programs (more than ten independent Linux processes) before adding features.
- `20261213-ticket-dashboard` — **Ticket Dashboard** — [topics/knowledge/ticket-dashboard.md](topics/knowledge/ticket-dashboard.md) — Obsidian Dataview dashboard listing all ticket notes in this topic, sorted by due date. Needs the Dataview plugin.
- `20261213-tk-001-fix-printf-output` — **TK-001 Fix printf output** — [topics/knowledge/tk-001-fix-printf-output.md](topics/knowledge/tk-001-fix-printf-output.md) — Ticket to fix the wrong output format in print_and_bar_message in demo.py.
- `20261213-tk-002-update-copilot-notes` — **TK-002 Update Copilot notes** — [topics/knowledge/tk-002-update-copilot-notes.md](topics/knowledge/tk-002-update-copilot-notes.md) — Ticket to write down how to use # in Copilot Chat to reference context, and save it to the knowledge base.
- File: [topics/knowledge/make-obsidian-kb.ps1](topics/knowledge/make-obsidian-kb.ps1) — PowerShell script (not a note) that creates the Obsidian folders, notes and tickets above on Windows.

### life
- `20261213-clothing-warmth-26` — **26度穿衣法：衣服的度数表** — [topics/life/clothing-warmth-26.md](topics/life/clothing-warmth-26.md) — How many degrees each garment counts for the 26-degree dressing rule, and how to add layers.

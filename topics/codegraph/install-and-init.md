---
id: 20261213-codegraph-install
title: Install CodeGraph and initialize a project
tags: [codegraph]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-codegraph-copilot-vscode, 20261213-codegraph-claude-desktop]
summary: How to install the CodeGraph CLI on Windows and build a project's code graph with codegraph init.
---

# Install CodeGraph and initialize a project

> Summary: How to install the CodeGraph CLI on Windows and build a project's code graph with `codegraph init`.

## Context
CodeGraph builds a local code graph of a project so AI tools (GitHub Copilot, Claude Desktop, and others) can query it through MCP. It runs locally and does not send code anywhere.

## Details
1. Install on Windows (PowerShell):
   ```powershell
   irm https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.ps1 | iex
   ```
   If Node.js is already installed, you can use `npm i -g @colbymchenry/codegraph` instead.
2. Open a new terminal so the `codegraph` command is on PATH.
3. Go to the project folder and run:
   ```powershell
   cd C:\path\to\your-project
   codegraph init
   ```
   This creates a `.codegraph/` folder and builds the graph. After that, file changes sync automatically.

`codegraph init` only indexes a project. It does not connect any AI tool. To connect a tool, see the Copilot and Claude Desktop notes linked below.

## Related
- [Configure CodeGraph for GitHub Copilot in VS Code](copilot-vscode.md)
- [Configure CodeGraph for Claude Desktop](claude-desktop.md)

---
id: 20261213-codegraph-copilot-vscode
title: Configure CodeGraph for GitHub Copilot in VS Code
tags: [codegraph, mcp]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-codegraph-install]
summary: How to connect CodeGraph to GitHub Copilot in VS Code as an MCP server, automatically or by hand.
---

# Configure CodeGraph for GitHub Copilot in VS Code

> Summary: How to connect CodeGraph to GitHub Copilot in VS Code as an MCP server, automatically or by hand.

## Context
GitHub Copilot in VS Code can call MCP servers in agent mode. CodeGraph is one of them. Install the CLI first (see [Install CodeGraph and initialize a project](install-and-init.md)).

## Details
**Option 1: automatic.** Run:
```powershell
codegraph install
```
Select GitHub Copilot (VS Code) when prompted.

To print the config without writing any files:
```powershell
codegraph install --print-config copilot-vscode
```

**Option 2: by hand.** Create `.vscode/mcp.json` in the project root:
```json
{
  "servers": {
    "codegraph": {
      "type": "stdio",
      "command": "codegraph",
      "args": ["serve", "--mcp"]
    }
  }
}
```

**Check it works.** Restart VS Code. In Copilot Chat, switch to Agent mode and look for CodeGraph in the tools list. The main tool is `codegraph_explore`.

## Related
- [Install CodeGraph and initialize a project](install-and-init.md)
- [Configure CodeGraph for Claude Desktop](claude-desktop.md)

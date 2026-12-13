---
id: 20261213-codegraph-claude-desktop
title: Configure CodeGraph for Claude Desktop
tags: [codegraph, mcp]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-codegraph-install, 20261213-codegraph-disable-old-config, 20261213-codegraph-known-limits]
summary: How to add CodeGraph to Claude Desktop by editing claude_desktop_config.json, including the full-path fix for Windows.
---

# Configure CodeGraph for Claude Desktop

> Summary: How to add CodeGraph to Claude Desktop by editing claude_desktop_config.json, including the full-path fix for Windows.

## Context
`codegraph install` does not configure Claude Desktop, so this step is manual. Install the CLI first (see [Install CodeGraph and initialize a project](install-and-init.md)).

## Details
1. Open the config file:
   - Windows: `%APPDATA%\Claude\claude_desktop_config.json` (paste into the File Explorer address bar)
   - macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
   - Or in Claude Desktop: Settings → Developer → Edit Config
2. Add the server. If the file is new or empty:
   ```json
   {
     "mcpServers": {
       "codegraph": {
         "command": "codegraph",
         "args": ["serve", "--mcp"]
       }
     }
   }
   ```
   If the file already has an `mcpServers` section, add only the `"codegraph": { ... }` block inside it. Put a comma after the entry before it. Do not create a second `mcpServers` key.
3. If Claude Desktop cannot find `codegraph`, use the full path. Run `where codegraph` in PowerShell (Windows) or `which codegraph` in Terminal (macOS). On Windows, double the backslashes:
   ```json
   "command": "C:\\Users\\YourName\\AppData\\Roaming\\npm\\codegraph.cmd"
   ```
4. Quit Claude Desktop completely (system tray on Windows, menu bar on macOS), then reopen it. Closing the window is not enough.
5. In a chat, check the tools icon to confirm CodeGraph is listed.

**Project path.** Claude Desktop starts the server from its own working folder, not from your project folder. When asking about code, include the project path. CodeGraph tools accept a `projectPath` argument.

## Related
- [Install CodeGraph and initialize a project](install-and-init.md)
- [Configure CodeGraph for GitHub Copilot in VS Code](copilot-vscode.md)
- [Disable an old MCP server in claude_desktop_config.json](disable-old-config.md)
- [CodeGraph known limits](known-limits.md)

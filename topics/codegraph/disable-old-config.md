---
id: 20261213-codegraph-disable-old-config
title: Disable an old MCP server in claude_desktop_config.json
tags: [mcp]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-codegraph-claude-desktop]
summary: Why JSON comments do not work in claude_desktop_config.json, and how to turn off an old MCP server by removing its block and keeping a backup.
---

# Disable an old MCP server in claude_desktop_config.json

> Summary: Why JSON comments do not work in claude_desktop_config.json, and how to turn off an old MCP server by removing its block and keeping a backup.

## Context
Claude Desktop reads `claude_desktop_config.json` as strict JSON. JSON has no comment syntax. Lines starting with `//` or `#` make the whole file invalid, and Claude Desktop may then ignore all of its settings.

## Details
1. Open `claude_desktop_config.json`.
2. Cut the old server block, including its name and braces. Paste it into a separate text file to keep as a backup.
3. Fix the commas:
   - If the removed block was first, remove its trailing comma.
   - If it was last, remove the comma after the entry before it.
4. Save the file, then fully quit and reopen Claude Desktop.

To turn the old server back on, paste the saved block back into `mcpServers`.

## Related
- [Configure CodeGraph for Claude Desktop](claude-desktop.md)

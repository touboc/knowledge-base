---
id: 20261213-ticket-dashboard
title: Ticket Dashboard
tags: [obsidian]
created: 2026-12-13
updated: 2026-12-13
related: []
summary: Obsidian Dataview dashboard listing all ticket notes in this topic, sorted by due date. Needs the Dataview plugin.
---

# Ticket Dashboard

All tickets, sorted by due date.

```dataview
TABLE status, priority, due
FROM "topics/knowledge"
WHERE contains(tags, "ticket")
SORT due ASC
```

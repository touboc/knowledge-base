---
id: 20261213-codegraph-known-limits
title: CodeGraph known limits
tags: [codegraph, c]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-codegraph-claude-desktop, 20261213-codegraph-install]
summary: What CodeGraph does not find or may trim, such as #define macros, so you know when to read source files directly.
---

# CodeGraph known limits

> Summary: What CodeGraph does not find or may trim, such as #define macros, so you know when to read source files directly.

## Context
These limits were found while using CodeGraph on a C project (`Student-Grade-Management-System-main`).

## Details
- **Preprocessor macros are not indexed.** For example, `# define MAXNUM 80` in `Student.h` does not appear in a `codegraph_explore` search for `MAXNUM` or "define macro". Read the header file directly to find macros.
- **Long results are trimmed.** Some function bodies are cut from the output and shown as gaps. Query the exact function name again to get its full source, or open the file.
- **Caller lists may be incomplete.** The "blast radius" section shows the number of callers, but it may not show the exact call line. Confirm call sites in the source file.
- **"No tests found" is a graph result.** It only means no test was linked by the graph within three caller hops.

## Related
- [Configure CodeGraph for Claude Desktop](claude-desktop.md)
- [Install CodeGraph and initialize a project](install-and-init.md)

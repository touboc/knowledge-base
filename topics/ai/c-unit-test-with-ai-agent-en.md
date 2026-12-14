---
id: 20261214-c-unit-test-with-ai-agent-en
title: Four Lessons on Using an AI Agent for C Unit Tests
tags: [ai, c, git]
created: 2026-12-14
updated: 2026-12-14
related: [20261214-c-unit-test-with-ai-agent, 20261213-c-legacy-code-reading, 20261213-printf-debugging]
summary: Four lessons from using an AI agent to write GDB-based unit tests for one function in a C project, plus two improvements: a loop round limit and a per-round log file.
---

# Four Lessons on Using an AI Agent for C Unit Tests

> Summary: Four lessons from using an AI agent to write GDB-based unit tests for one function in a C project, plus two improvements: a loop round limit and a per-round log file.

## Context
The goal was to write a unit test for one function (function A) in a C project, using GDB. Giving the AI the whole project and asking it to test function A did not work well. The AI could not finish the job on its own.

## Details

### Lesson 1: Give the AI a small example that runs
- Write a small example yourself. It does not need to be complete, and it does not need to test function A. It only needs to compile and run.
- Give it to the AI and ask it to improve the example step by step, until it can reach function A.
- When the AI cannot work out the next step by itself, a person needs to give a concrete example and guide it.

### Lesson 2: Automate the whole process with a loop
- The loop is: the AI edits the test case, uploads it to a server and runs it, fetches the output back, then analyzes it.
- Each step should not need a person to copy files or results by hand. That is too slow and too tiring.
- Let the AI make its own plan, check its own work, and improve it. The whole process should run as a loop.

**Improvement: set a limit on loop rounds.** For example, tell the AI: "Run at most 5 rounds. If the test still does not pass after 5 rounds, stop and report the current log and the reason for the failure to me." This stops the AI from looping forever or changing the code in the wrong direction. Start with a small number and raise it only when needed.

### Lesson 3: Start with an easy end condition and tighten it over time
- At first, set an easy end condition so the loop can finish and you can see progress.
- Then make the condition stricter, step by step, until it matches the real goal.
- You do not need to think of every end condition at the start.

### Lesson 4: Save every version with a version control tool
- AI changes are not stable. Sometimes they are good, and sometimes they are bad.
- Commit every version with Git or SVN, including the good and the bad ones.
- Keep the bad versions too. If you need one back, you can find it. If a change goes wrong, you can roll back.

**Improvement: write each round's log to its own file.** In GitHub Copilot Chat inside VS Code, the output keeps refreshing, so the log is hard to read and go back to. Ask the AI to write each round's log to its own file, for example one markdown file per round in a `log/` folder. Then the logs stay on disk, can be opened in VS Code, and can be matched with the Git commit history.

## Related
- [Four Lessons on Using an AI Agent for C Unit Tests (Chinese version)](c-unit-test-with-ai-agent.md) — the original notes in Chinese.
- [C Legacy Code Reading](../knowledge/c-legacy-code-reading.md) — the C project this work was done on.
- [Printf Debugging](../knowledge/printf-debugging.md) — another debugging method for C code.

## Open question
- The version control tool is not yet decided: Git or SVN.

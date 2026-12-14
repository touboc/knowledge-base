---
id: 20261214-c-unit-test-with-ai-agent
title: AI Agent 做 C 语言单体测试的四点心得
tags: [ai, c, git]
created: 2026-12-14
updated: 2026-12-14
related: [20261213-c-legacy-code-reading, 20261213-printf-debugging]
summary: Four lessons from using an AI agent to write GDB-based unit tests for one function in a C project, plus two improvements: a loop round limit and a per-round log file.
---

# AI Agent 做 C 语言单体测试的四点心得

> Summary: Four lessons from using an AI agent to write GDB-based unit tests for one function in a C project, plus two improvements: a loop round limit and a per-round log file.

## Context
The task was to write a unit test for one function (function A) in a C project, using GDB. Giving the AI the whole project and asking for a test for function A did not work well. The AI could not finish the job on its own.

## Details

### 心得一：先给 AI 一个能跑的小例子
- Write a small example yourself. It does not need to be complete, and it does not need to test function A. It only needs to compile and run.
- Give it to the AI and ask it to improve the example step by step, until it can reach function A.
- When the AI cannot work out the next step by itself, a person needs to give a concrete example and guide it.

### 心得二：用 loop 把整个流程自动化
- The loop is: the AI edits the test case, uploads it to a server and runs it, fetches the output back, then analyzes it.
- Each step should not need a person to copy files or results by hand. That is too slow and too tiring.
- Let the AI make its own plan, check its own work, and improve it. The whole process should run as a loop.

**改进建议：给 loop 设置轮数上限。** For example, tell the AI: "最多循环 5 轮。如果 5 轮后测试还没通过，就停下来，把当前日志和失败原因汇报给我。" This stops the AI from looping forever or changing the code in the wrong direction. Start with a small number and raise it only when needed.

### 心得三：结束条件（check 条件）从简单开始，逐步提高
- At first, set an easy end condition so the loop can finish and you can see progress.
- Then make the condition stricter, step by step, until it matches the real goal.
- You do not need to think of every end condition at the start.

### 心得四：每个版本都用版本管理工具保存
- AI changes are not stable. Sometimes they are good, and sometimes they are bad.
- Commit every version with Git or SVN, including the good and the bad ones.
- Keep the bad versions too. If you need one back, you can find it. If a change goes wrong, you can roll back.

**改进建议：每轮日志写入单独文件。** In GitHub Copilot Chat inside VS Code, the output keeps refreshing, so the log is hard to read and go back to. Ask the AI to write each round's log to its own file, for example one markdown file per round in a `log/` folder. Then the logs stay on disk, can be opened in VS Code, and can be matched with the Git commit history.

## Related
- [C Legacy Code Reading](../knowledge/c-legacy-code-reading.md) — the C project this work was done on.
- [Printf Debugging](../knowledge/printf-debugging.md) — another debugging method for C code.

## 待确认
- The version control tool in use is not yet decided: Git or SVN.

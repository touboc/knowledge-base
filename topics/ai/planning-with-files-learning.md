---
id: 20261220-planning-with-files-learning
title: planning-with-files skill 学习笔记
tags: [ai]
created: 2026-12-20
updated: 2026-12-20
related: [20261214-c-unit-test-with-ai-agent]
summary: 学习 planning-with-files skill 的用法：三文件规划、Plan/Work/Save 流程、init 与 check 脚本、可选功能，以及在桌面版和免费版上的限制。
---

# planning-with-files skill 学习笔记

> Summary: 学习 planning-with-files skill 的用法：三文件规划、Plan/Work/Save 流程、init 与 check 脚本、可选功能，以及在桌面版和免费版上的限制。

## Context
编码代理在长任务中容易忘记需求，还会误报已完成。planning-with-files 让代理把目标、阶段、发现和测试结果写进三个 Markdown 文件。上下文被清空、程序崩溃或任务交接时，代理可以读这些文件接着做。

- 来源：GitHub OthmanAdi/planning-with-files，本地副本版本 v3.34.2，入口是 `skills/planning-with-files/SKILL.md`。
- 学习时的演示目录：`C:\My\ClaudeFileSystem\pwf-demo\.planning\learn-pwf\`。

## Details

### 三个文件
- `task_plan.md`：目标、下一步、阶段和状态。
- `findings.md`：需求、调研结果、技术决定和问题。
- `progress.md`：按时间记录做了什么、改了哪些文件、测试结果、错误，以及 checkpoint 行。

### 核心流程：Plan、Work、Save
- **Plan**：选定任务，写目标、约束、阶段和唯一的 Next Step。每个结果配一个具体的检查。
- **Work**：做重大决定或恢复工作前，重读计划，对照用户最新要求检查实际进展。改动要小，并且是被授权的。
- **Save**：持久的发现写进 findings.md；改动、各需求的最新结果和下一步追加到 progress.md。

### 何时用哪种方式
- **简单请求**：直接在对话中给快速计划，不建文件，除非用户要求保存。
- **一个结果、一个检查**：用 `--quick`（PowerShell 为 `-Quick`），只建一个阶段。
- **有依赖、不确定或要交接**：建完整计划，也就是三文件结构。

### 请求变化时
保留原目标；按顺序应用修正；只替换冲突的部分；不要因为计划里还留着旧规则就恢复它；每个修正只记录一次。

### 计划格式规则
- 阶段数为 3 到 7 个。
- 状态只能是 `pending`、`in_progress`、`complete` 之一。
- 每个阶段标题为 `### Phase N: 名称`，并且只有一个 `**Status:**` 行。
- 阶段内用复选框记录检查项。复选框没有全部勾选时，阶段保持未完成。

### 脚本
- **init-session**：`.\init-session.ps1 [-Template TYPE] [项目名]`。可选参数有 `-Quick`、`-PlanDir`、`-Autonomous`、`-Gated`、`-Help`。
  - 不带名字时，在当前目录建文件。
  - 带名字或 `-PlanDir` 时，建 `.planning/<日期>-<slug>/`，登记为活动计划，并打印 PLAN_ID。
  - 只创建不存在的文件，不会覆盖已有内容。
- **check-complete -Validate**：只检查格式，不通过时退出码为 1。
- **check-complete 默认模式**：只统计阶段数（如 "x/y phases complete"），退出码总是 0。全部完成时仍会提示要验证交付物。

**要分清两件事**：格式通过不代表任务做对了；阶段全部完成也不代表交付物已验证。

### 查看状态
- Claude 插件：`/planning-with-files:status`。
- Pi：`/plan-status`，需要先安装扩展。
- 也可以在项目根目录运行 check-complete，它是只读的。

### 可选功能与风险
- **验证（verification.md、verify-plan.py）**：只有经授权的检查才会执行。它会以调用者的权限运行所给命令，除非宿主提供沙箱，否则没有隔离。运行前要先确认命令内容。
- **Autonomous / Gated 模式**：减少重复注入，或在支持的宿主上让代理在未完成时继续。
- **循环和定时（如 /plan-loop）**：需要用户授权，并通过宿主支持的方式设置。不安装系统服务。

### 平台限制
- 钩子（UserPromptSubmit、PreToolUse、PostToolUse、Stop、PreCompact）是 Claude Code 的机制，桌面聊天版不会触发。
- 脚本要在项目目录里用 shell（PowerShell 或 sh）执行。云端聊天环境碰不到你本机的项目。
- 免费版不含定时任务、浏览器控制和电脑控制。
- 桌面版的可行用法：手动按三文件规则记录。效果取决于是否每次都更新文件。

### 实践中的坑
- 阶段切换时要追加 checkpoint 行，这是模板的要求。前几次演示时我漏写了。
- 5-Question Reboot Check 里的 "Where am I" 要随阶段更新，否则会过期。
- checkpoint 只能追加，不能改写已有记录。我曾误改过上一条的 next action，后来还原了。
- 写完文件要读回核对。我曾写错"宿主"两个字，读回时才发现。

## Related
- [AI Agent 做 C 语言单体测试的四点心得](c-unit-test-with-ai-agent.md)：同样强调版本记录、每轮日志和循环上限。

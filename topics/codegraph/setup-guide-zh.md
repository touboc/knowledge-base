---
id: 20261213-codegraph-setup-zh
title: CodeGraph MCP 配置指南（中文）
tags: [codegraph, mcp]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-codegraph-install, 20261213-codegraph-copilot-vscode, 20261213-codegraph-claude-desktop, 20261213-codegraph-disable-old-config, 20261213-codegraph-known-limits]
summary: 中文总结：在 VS Code 的 GitHub Copilot 和 Claude Desktop 中配置 CodeGraph MCP 服务器的完整步骤。
---

# CodeGraph MCP 配置指南（中文）

> Summary: 中文总结：在 VS Code 的 GitHub Copilot 和 Claude Desktop 中配置 CodeGraph MCP 服务器的完整步骤。

## Context
本笔记是对前面几个英文笔记的中文汇总，涵盖从安装到两个客户端配置、停用旧配置和已知限制的完整流程。示例项目为 C 语言项目 `Student-Grade-Management-System-main`。

## Details

### 1. 安装 CodeGraph
Windows（PowerShell）：
```powershell
irm https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.ps1 | iex
```
已安装 Node.js 时也可以使用：
```powershell
npm i -g @colbymchenry/codegraph
```
安装后打开新的终端窗口，使 `codegraph` 命令生效。

### 2. 为项目建立索引
```powershell
cd C:\path\to\your-c-project
codegraph init
```
会创建 `.codegraph/` 目录并构建代码图，之后文件变化会自动同步。

### 3. 配置 GitHub Copilot（VS Code）
自动配置：
```powershell
codegraph install
```
在提示中选择 GitHub Copilot (VS Code)。查看配置但不写入文件：
```powershell
codegraph install --print-config copilot-vscode
```
手动配置：在项目根目录创建 `.vscode/mcp.json`：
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
重启 VS Code，在 Copilot Chat 的 Agent 模式下确认工具列表中有 CodeGraph。

### 4. 配置 Claude Desktop
配置文件位置：
- Windows：`%APPDATA%\Claude\claude_desktop_config.json`
- 系统当前位置  
set tt=C:\Users\user\AppData\Local\Claude-Data\claude_pzs8sxrjxfjjc\claude_desktop_config.json  
set ss=C:\My\daily\2026\12\13  
xcopy /y %tt% %ss%  
## mcp  
C:\Users\user\AppData\Local\Claude-Data\claude_pzs8sxrjxfjjc\claude_desktop_config.json  

- macOS：`~/Library/Application Support/Claude/claude_desktop_config.json`

也可以在 Claude Desktop 中打开：Settings → Developer → Edit Config。

添加以下内容（若文件已有 `mcpServers`，只添加 `codegraph` 这一段，并注意逗号；不要创建第二个 `mcpServers`）：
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
若找不到 `codegraph` 命令，改用完整路径（PowerShell 中运行 `where codegraph` 查看）。Windows 路径要写成双反斜杠：
```json
"command": "C:\\Users\\YourName\\AppData\\Roaming\\npm\\codegraph.cmd"
```
保存后完全退出 Claude Desktop（系统托盘中退出）再重新打开，并在聊天界面的工具图标中确认 CodeGraph 已加载。

注意：Claude Desktop 启动服务器时的工作目录不是项目目录，因此提问时需要提供项目路径（`projectPath`）。

### 5. 停用旧配置
JSON 不支持注释，不要使用 `//` 或 `#`。直接删除旧的服务器块：
1. 将旧配置块剪切并保存到单独的备份文本文件中。
2. 修正逗号：删除第一项时去掉其后的逗号；删除最后一项时去掉前一项末尾的逗号。
3. 保存后完全退出并重新打开 Claude Desktop。

恢复时，把备份内容粘贴回 `mcpServers` 中即可。

### 6. 验证
- 在 Copilot Chat（Agent 模式）或 Claude Desktop 中确认能看到 `codegraph_explore` 工具。
- 在测试项目上查询函数或文件，确认能返回源代码。

### 7. 已知限制
- CodeGraph 不索引预处理宏。例如 `Student.h` 中的 `# define MAXNUM 80` 无法通过 `codegraph_explore` 搜到，需要直接查看源文件。
- 长结果会被截断，需要用具体函数名重新查询，或直接打开文件。
- 调用者列表可能不完整，关键调用位置需要在源文件中核对。

## Related
- [Install CodeGraph and initialize a project](install-and-init.md)
- [Configure CodeGraph for GitHub Copilot in VS Code](copilot-vscode.md)
- [Configure CodeGraph for Claude Desktop](claude-desktop.md)
- [Disable an old MCP server in claude_desktop_config.json](disable-old-config.md)
- [CodeGraph known limits](known-limits.md)

---
id: 20261213-obsidian-kb-setup
title: Setting up a personal knowledge base in Obsidian
tags: [obsidian]
created: 2026-12-13
updated: 2026-12-13
related: [20261213-ticket-dashboard]
summary: Folder layout, bidirectional links, tickets and Dataview dashboards for a personal knowledge base in Obsidian.
---

# 用 Obsidian 建立个人知识库的方法

## 一、目录结构

先建立固定的编号文件夹，避免一开始分得太细：

- 00-Inbox：临时收集，之后再整理
- 01-Projects：正在进行的项目
- 02-Knowledge：可长期保存的知识点
- 03-Resources：参考资料、文档
- 04-Journal：日记和每日记录
- 05-Tickets：自己记录的任务单

文件夹使用英文加数字前缀，排序清楚，也方便脚本处理。

## 二、用双向链接连接知识

笔记之间用 [[ ]] 互相引用。比如 Git Workflow 里写 [[Git Stash]]，Git Stash 里也链回 [[Git Workflow]]。这样知识会形成网络，而不是一堆孤立的文件。

每条笔记尽量只讲一件事，标题写清楚，方便搜索和链接。

## 三、用 Ticket 管理任务

每个任务单独建一篇笔记，放在 05-Tickets 文件夹里。笔记顶部用属性记录状态：

- status：todo、doing 或 done
- priority：high、medium 或 low
- due：截止日期

ticket 可以链接到相关的知识笔记，例如 TK-001 链接到 Printf Debugging。

## 四、用 Dataview 生成总览

安装 Dataview 插件后，新建一篇总览笔记，用查询语句列出 05-Tickets 里的所有任务。表格中的标题可以直接点击，打开对应的 ticket。

ticket 变多时，可以拆成多篇总览，比如按状态或按优先级分开，各自开一个标签页切换。

## 五、定期回顾

每周花十分钟看一看新加的笔记，补上链接，清理 00-Inbox 里的内容。这样知识库才会持续有用，而不是只存不看。

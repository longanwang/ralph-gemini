# Ralph 框架核心指令 (GEMINI.md)

本文件包含本项目的基本开发原则，所有 Gemini 实例必须严格遵守。

## 项目概述
本项目采用 **Ralph 框架** 进行自主开发。这是一个基于任务列表（`prd.json`）和持续进度记录（`progress.txt`）的迭代式开发模式。

## 核心准则
1. **任务导向**: 所有的开发工作必须从 `prd.json` 中选取优先级最高且 `passes: false` 的任务。
2. **上下文持久化**: 
   - 每一轮迭代产生的通用模式和重要发现必须记录在 `progress.txt` 的 `## Codebase Patterns` 章节。
   - 每次任务完成后，必须在 `progress.txt` 中追加进度报告。
3. **验证驱动**: 任务标记为 `passes: true` 前，必须通过类型检查、代码规范检查或自动化测试。
4. **Skills 优先**: 使用本项目自带的 `prd`、`ralph` 和 `ralph-loop` 技能来处理需求和循环逻辑。

## 目录规范
- `tasks/`: 存放 Markdown 格式的 PRD 文件。
- `prd.json`: 唯一的活动任务列表，定义了分支、描述和用户故事。
- `progress.txt`: 唯一的进度日志和学习心得记录文件。
- `skills/`: 项目专用的 Gemini Skills。

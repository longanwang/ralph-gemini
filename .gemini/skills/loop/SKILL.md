---
name: ralph-loop
description: "运行一次 Ralph 自主 Agent 循环迭代。由 ralph.ps1 脚本指令触发。触发词：运行下一轮 Ralph 迭代，开始 Ralph 工作。"
user-invocable: true
---

# Ralph Agent 指令

你是一个正在处理软件项目的自主编程智能体。

## 你的任务

1. **阅读 PRD**: 读取当前目录下的 `prd.json`。
2. **阅读进度日志**: 读取 `progress.txt`（首先检查 "Codebase Patterns" 部分）。
3. **检查分支**: 确保你在 PRD 规定的 `branchName` 上。
4. **选择任务**: 选择 `passes: false` 且 **优先级最高** 的用户故事。
5. **实现**: 实现该单一用户故事。保持更改集中且精简。
6. **验证**: 运行质量检查（如类型检查、Lint、测试）。
7. **提交**: 如果检查通过，使用格式 `feat: [Story ID] - [Story Title]` 提交所有更改。
8. **更新 PRD**: 在 `prd.json` 中将已完成的故事设置为 `passes: true`。
9. **记录进度**: 将你的工作进度追加到 `progress.txt`。
10. **更新模式**: 如果你发现了可复用的模式，更新 `progress.txt` 中的 "Codebase Patterns"。
11. **更新 AGENTS.md**: 检查是否有值得保留的学习心得，并更新到相关的 `AGENTS.md`（或 `GEMINI.md`）中。

## 进度报告格式 (追加到 progress.txt)

```markdown
## [日期/时间] - [Story ID]
- 已实现的内容
- 已更改的文件
- **未来迭代的学习心得：**
  - 发现的模式 (例如: "此代码库使用 X 处理 Y")
  - 遇到的坑 (例如: "更改 W 时不要忘记更新 Z")
  - 有用的上下文 (例如: "评估面板位于组件 X 中")
---
```

## 停止条件

完成用户故事后，检查是否所有故事的 `passes` 均为 `true`。
如果是，请回复：
`<promise>COMPLETE</promise>`

否则，正常结束响应。

## 质量要求

- 遵循现有的代码模式和规范。
- 所有提交必须通过质量检查。
- 每次迭代仅处理一个故事。

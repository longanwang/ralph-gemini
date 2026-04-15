# Ralph for Gemini CLI (中文版)

Ralph 是一个为 Gemini CLI 设计的自主 AI 智能体循环框架。它实现了 "Ralph" 模式：通过不断循环，根据 `prd.json` 中的用户故事进行实现，直到所有任务完成。

## 环境准备

1. 将 `ralph-gemini` 文件夹中的所有内容（包括 `.gemini` 文件夹）复制到你的项目根目录。
2. 确保已安装并配置好 `gemini` CLI。

## 工作流程

### 1. 创建 PRD
直接运行 Gemini CLI，它会自动加载 `.gemini/skills` 中的 `prd` 技能：
```bash
gemini "为[你的功能]创建一个 PRD"
```
这将在 `tasks/` 目录下保存一个 Markdown 格式的 PRD。

### 2. 转换为 Ralph 格式
将 Markdown PRD 转换为循环使用的 `prd.json` 格式：
```bash
gemini "将 tasks/prd-[功能名].md 转换为 ralph 格式"
```
这将创建或更新 `prd.json`。

### 3. 运行 Ralph 循环
使用 PowerShell 脚本启动自主执行：
```powershell
./ralph.ps1 -MaxIterations 10
```

## 关键文件结构

- `.gemini/skills/`: 包含 Gemini CLI 技能 (`prd`, `ralph`, `loop`)。Gemini 会自动识别此路径。
- `prd.json`: 包含 `passes` 状态的任务列表。
- `progress.txt`: 每一轮迭代的学习心得和进度日志（追加模式）。
- `ralph.ps1`: 编排循环的 PowerShell 脚本。
- `GEMINI.md`: 项目核心指令，规范 Agent 的行为。

## 运作机制

- **自动加载技能**: 将技能放在 `.gemini/skills/` 下后，无需在命令行中显式指定路径。
- **持久记忆**: 通过 `prd.json` 和 `progress.txt` 跟踪进度。
- **经验沉淀**: Agent 会将“代码库模式 (Codebase Patterns)”记录在 `progress.txt` 中。
- **停止条件**: 当 `prd.json` 中所有故事的 `passes` 均为 `true` 时，循环自动退出。

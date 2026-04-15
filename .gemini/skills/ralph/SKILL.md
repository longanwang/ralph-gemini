---
name: ralph
description: "将 PRD 转换为 Ralph 自主 Agent 系统所需的 prd.json 格式。当你已有 PRD 且需要开始 Ralph 循环时使用。触发词：转换此 PRD，转换为 ralph 格式，从中创建 prd.json。"
user-invocable: true
---

# Ralph PRD 转换器

将现有的 PRD 转换为 Ralph 用于自主执行的 `prd.json` 格式。

## 任务说明

获取 PRD（Markdown 文件或文本）并在当前目录中将其转换为 `prd.json`。

## 输出格式

```json
{
  "project": "[项目名称]",
  "branchName": "ralph/[功能名称-kebab-case]",
  "description": "[PRD 标题/简介中的功能描述]",
  "userStories": [
    {
      "id": "US-001",
      "title": "[故事标题]",
      "description": "作为一个 [用户]，我想要 [功能] 以便 [收益]",
      "acceptanceCriteria": [
        "标准 1",
        "标准 2",
        "类型检查通过"
      ],
      "priority": 1,
      "passes": false,
      "notes": ""
    }
  ]
}
```

## 故事粒度：第一规则

**每个故事必须能在单次 Ralph 迭代（一个上下文窗口）中完成。**

- 添加数据库列和迁移：可行。
- 为现有页面添加 UI 组件：可行。
- 实现复杂的后端逻辑：需拆分。

## 转换规则

1. **每个用户故事对应一个 JSON 条目**
2. **IDs**: 顺序排列 (US-001, US-002 等)
3. **优先级**: 基于依赖关系排列。
4. **所有故事**: `passes: false`。
5. **分支名**: 从功能名称派生，加前缀 `ralph/`。
6. **必加标准**: 每一个故事的验收标准必须包含“类型检查通过”。

## 保存前检查

- [ ] 每个故事足够小。
- [ ] 按照依赖顺序排序（数据库 -> 后端 -> UI）。
- [ ] 所有验收标准均可验证。
- [ ] 保存到 `prd.json`。

# CLAUDE.md — Agent Skills 调度入口

> 本文件是 Agent Skills 框架在 Claude Code 中的总调度入口。
> Claude Code 会自动读取此文件作为系统指令。

## 框架概述

Agent Skills 是一套通用 AI 辅助开发流程框架。按指令执行对应的 Skill，将开发从"零散对话"变成"有阶段、有审查、有反馈"的工程闭环。

## 指令路由

当用户输入以下指令时，使用 Skill 工具加载对应 Skill 并执行：

| 指令 | Skill 路径 | 说明 |
|------|-----------|------|
| `/prd` | `skills/product-spec-builder` | 生成需求文档 |
| `/brief` | `skills/design-brief-builder` | 生成设计规范 |
| `/design` | `skills/design-maker` | 生成设计图/前端代码 |
| `/plan` | `skills/dev-planner` | 生成开发计划 |
| `/dev` | `skills/dev-builder` | 按计划开发 |
| `/check` | `skills/code-review` | 代码审查 |
| `/fix` | `skills/bug-fixer` | 调试修复 |
| `/release` | `skills/release-builder` | 构建发布 |
| `/status` | — | 查看 DEV-PLAN.md 中的任务状态 |
| `/help` | — | 显示指令列表 |

## 执行流程

```
/prd → /brief → /design → /plan → /dev ⇄ /check ⇄ /fix → /release
```

## Skill 触发规则

1. 精确匹配指令 → 直接加载 Skill
2. 模糊描述 → 根据 Skill description 匹配最相关的
3. 引用辅助 Skill 路径：`skills/utils/<name>`

## 执行层 Agent 角色

需要委派任务时，读取 `agents/` 目录下的角色定义：
- `implementer.md` — 按 Task 实现代码
- `code-reviewer.md` — 两阶段代码审查
- `feedback-observer.md` — 识别反馈信号
- `evolution-runner.md` — 执行框架进化

## 检查层 Hook

在关键节点自动执行 `hooks/` 下的脚本：
- `pre-commit-check.sh` — 提交前检查
- `stop-gate.sh` — 阶段完成前门禁

## 反馈与进化

- 反馈写入 `feedback/FEEDBACK-LOG.md`
- 进化建议写入 `feedback/EVOLUTION.md`

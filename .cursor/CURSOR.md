# CURSOR.md — Agent Skills 调度入口

> 本文件是 Agent Skills 框架在 Cursor 中的总调度入口。
> 使用前请先告诉 Cursor：「请先读取 `.cursor/CURSOR.md`，然后按里面的流程协助我」。

## 框架概述

Agent Skills 是一套通用 AI 辅助开发流程框架。所有开发活动按阶段执行，每个阶段有对应的规则文件。

## 指令集

| 指令 | 说明 | 对应规则 |
|------|------|---------|
| `/prd` | 生成需求文档 | `rules/stage-rules.mdc` |
| `/brief` | 生成设计规范 | `rules/stage-rules.mdc` |
| `/design` | 生成设计图/代码 | `rules/stage-rules.mdc` |
| `/plan` | 生成开发计划 | `rules/stage-rules.mdc` |
| `/dev` | 按计划开发 | `rules/stage-rules.mdc` |
| `/check` | 代码审查 | `rules/review-rules.mdc` |
| `/fix` | 调试修复 | `rules/stage-rules.mdc` |
| `/release` | 构建发布 | `rules/commit-rules.mdc` |
| `/status` | 查看进度 | — |
| `/help` | 查看指令 | — |

## 执行流程

```
/prd → /brief → /design → /plan → /dev ⇄ /check ⇄ /fix → /release
```

## 规则文件

- `rules/trigger-rules.mdc` — 指令触发规则
- `rules/stage-rules.mdc` — 阶段执行规则
- `rules/review-rules.mdc` — 代码审查规则
- `rules/commit-rules.mdc` — 提交规范
- `rules/feedback-rules.mdc` — 反馈沉淀规则

## Skills 位置

Cursor 通过读取 `.agent/skills/` 下的 SKILL.md 获取执行指令。每个 Skill 目录包含一个 SKILL.md 文件，定义了 name、description 和执行步骤。

## 注意

Cursor 只能通过项目层读取规则，无法像 Claude Code 一样自动读取用户目录。确保 `.cursor/` 在项目根目录中。

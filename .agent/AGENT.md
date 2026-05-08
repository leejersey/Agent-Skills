# Agent Skills — 调度入口

> 本文件是 Agent Skills 框架的总调度入口，适用于 Antigravity（Gemini）平台。

## 框架概述

Agent Skills 是一套通用 AI 辅助开发流程框架，将"零散对话"变成"有阶段、有审查、有反馈"的工程闭环。

## 五层结构

```
┌─────────────────────────────────────────┐
│             调度层 AGENT.md              │  ← 你在这里
├─────────────────────────────────────────┤
│  执行层  implementer │ code-reviewer    │
│          feedback-observer │ evolution  │
├─────────────────────────────────────────┤
│  引导层  product-spec │ design-brief    │
│          design-maker │ dev-planner     │
│          dev-builder │ bug-fixer        │
│          code-review │ release-builder  │
├─────────────────────────────────────────┤
│  检查层  pre-commit │ stop-gate        │
│          auto-push │ detect-feedback    │
├─────────────────────────────────────────┤
│  进化层  FEEDBACK-LOG │ EVOLUTION       │
└─────────────────────────────────────────┘
```

## 指令集

| 指令 | 触发 Skill | 说明 |
|------|-----------|------|
| `/prd` | `product-spec-builder` | 生成或更新需求文档 |
| `/brief` | `design-brief-builder` | 生成或更新设计规范 |
| `/design` | `design-maker` | 生成设计图或前端代码 |
| `/plan` | `dev-planner` | 生成或更新开发计划 |
| `/dev` | `dev-builder` | 按计划逐 Task 开发 |
| `/check` | `code-review` | 代码审查 |
| `/fix` | `bug-fixer` | 调试修复 |
| `/release` | `release-builder` | 构建发布 |
| `/status` | — | 查看项目进度 |
| `/help` | — | 查看全部指令 |

## 工作流

标准开发流程按以下顺序执行：

```
/prd → /brief → /design → /plan → /dev → /check → /fix → /release
  │                                  │       │        │
  │                                  │       └───────→│ (审查不通过则修复)
  │                                  └───────────────→│ (每个 Task 审查)
  └─ 反馈沉淀到 feedback/ ──→ 进化 ──→ 更新 Skills
```

## 辅助 Skills

以下 Skills 在主流程中按需调用：

| Skill | 说明 | 调用时机 |
|-------|------|---------|
| `utils/tdd` | 测试驱动开发 | `/dev` 时自动引用 |
| `utils/verification` | 完成前验证 | 所有阶段完成前 |
| `utils/doc-generator` | 文档生成 | `/release` 时 |
| `utils/prompt-engineer` | Prompt 设计 | AI 功能开发时 |
| `utils/migration-helper` | 数据库迁移 | Schema 变更时 |
| `utils/refactor-guru` | 代码重构 | `/dev` 中重构任务 |
| `utils/perf-optimizer` | 性能优化 | 性能问题排查时 |
| `utils/security-audit` | 安全审计 | `/check` 时引用 |

## Skill 触发规则

1. 用户输入指令（如 `/prd`）→ 直接触发对应 Skill
2. 用户描述意图（如"帮我梳理需求"）→ 匹配 Skill description 触发
3. 如有多个 Skill 匹配，优先触发流程类 Skill，再触发工具类 Skill

## 产物路径约定

| 产物 | 路径 |
|------|------|
| 需求文档 | `Product-Spec.md` |
| 设计规范 | `Design-Brief.md` |
| 开发计划 | `DEV-PLAN.md` |
| 反馈日志 | `.agent/feedback/FEEDBACK-LOG.md` |
| 进化建议 | `.agent/feedback/EVOLUTION.md` |

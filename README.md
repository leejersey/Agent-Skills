<div align="center">

# 🤖 Agent Skills

**通用 AI 辅助开发流程框架**

把 AI 辅助开发从"零散对话"变成"有阶段、有审查、有反馈"的工程闭环。

[📌 简介](#-简介) · [✨ 能力](#-主要能力) · [⚡ 快速开始](#-快速开始) · [🧭 五层结构](#-五层结构) · [⌨️ 指令集](#-指令集) · [📦 安装](#-安装) · [🤝 贡献](#-参与贡献)

</div>

---

## 📌 简介

Agent Skills 是一套面向产品开发全流程的 AI Agent 框架。它将需求、设计、计划、实现、审查、修复、发布和反馈串成一个可控的开发闭环，适用于 **Claude Code**、**Antigravity (Gemini)**、**Cursor** 三大平台。

## ✨ 主要能力

- 🎯 把模糊想法整理成结构化需求（`/prd`）
- 🎨 把抽象风格偏好整理成明确设计规范（`/brief`）
- 📐 把设计规范转化为视觉产物或前端代码（`/design`）
- 📋 把项目拆成可执行的阶段与任务（`/plan`）
- ⚡ 把实现、审查、修复、发布串成闭环（`/dev` → `/check` → `/fix` → `/release`）
- 🧬 把反馈沉淀为规则、经验和新的工作协议

## 🧭 五层结构

```
┌─────────────────────────────────────────────┐
│  调度层   AGENT.md / CLAUDE.md / CURSOR.md  │
├─────────────────────────────────────────────┤
│  执行层   implementer │ code-reviewer       │
│           feedback-observer │ evolution     │
├─────────────────────────────────────────────┤
│  引导层   product-spec │ design-brief       │
│           design-maker │ dev-planner        │
│           dev-builder │ bug-fixer           │
│           code-review │ release-builder     │
├─────────────────────────────────────────────┤
│  检查层   pre-commit │ stop-gate            │
│           auto-push │ detect-feedback       │
├─────────────────────────────────────────────┤
│  进化层   FEEDBACK-LOG │ EVOLUTION          │
└─────────────────────────────────────────────┘
```

## ⌨️ 指令集

| 指令 | 说明 | 输出产物 |
|------|------|---------|
| `/prd` | 生成或更新需求文档 | `Product-Spec.md` |
| `/brief` | 生成或更新设计规范 | `Design-Brief.md` |
| `/design` | 生成设计图或前端代码 | 设计图 / 组件代码 |
| `/plan` | 生成或更新开发计划 | `DEV-PLAN.md` |
| `/dev` | 按计划逐 Task 开发 | 实现代码 + 测试 |
| `/check` | 代码审查 | 审查报告 |
| `/fix` | 调试修复 | 修复代码 + 回归测试 |
| `/release` | 构建发布 | Changelog + Tag |
| `/status` | 查看项目进度 | — |
| `/help` | 查看全部指令 | — |

## ⚡ 快速开始

### 标准流程

```
1. /prd        → 生成 Product-Spec.md
2. /brief      → 生成 Design-Brief.md
3. /design     → 生成设计图或原型
4. /plan       → 生成 DEV-PLAN.md
5. /dev        → 按 Task 实现代码
6. /check      → 代码审查
7. /fix        → 修复审查问题
8. /release    → 构建发布
```

### 简化流程（小项目）

```
1. /prd        → 快速梳理需求
2. /plan       → 直接生成开发计划
3. /dev        → 开发
4. /release    → 发布
```

## 📦 安装

### macOS / Linux

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/leejersey/agent-skills/main/init.sh)"
```

### 本地安装

```bash
cd your-project/
bash /path/to/agent-skills/init.sh full
```

### 安装模式

| 模式 | 内容 | 适用场景 |
|------|------|---------|
| `min` | 仅 `.cursor/` 规则 | Cursor 用户快速上手 |
| `full` | `.agent/` + `.claude/` + `.cursor/` + `templates/` | 完整框架 |

## 🤖 三平台配置

### Antigravity (Gemini)

`.agent/AGENT.md` 会被自动加载。Skills 在 `.agent/skills/` 下。

### Claude Code

将 `.claude/` 放到用户目录或项目根目录。Claude Code 自动读取 `.claude/CLAUDE.md`。

### Cursor

将 `.cursor/` 放到项目根目录。使用前告诉 Cursor：

> 请先读取 `.cursor/CURSOR.md`，然后按里面的流程协助我。

## 📁 项目结构

```text
agent-skills/
├── README.md
├── LICENSE
├── init.sh
├── .gitignore
├── templates/
│   ├── Product-Spec.md
│   ├── Design-Brief.md
│   └── DEV-PLAN.md
├── .agent/
│   ├── AGENT.md
│   ├── skills/
│   │   ├── product-spec-builder/
│   │   ├── design-brief-builder/
│   │   ├── design-maker/
│   │   ├── dev-planner/
│   │   ├── dev-builder/
│   │   ├── bug-fixer/
│   │   ├── code-review/
│   │   ├── release-builder/
│   │   └── utils/
│   │       ├── tdd/
│   │       ├── verification/
│   │       ├── doc-generator/
│   │       ├── prompt-engineer/
│   │       ├── migration-helper/
│   │       ├── refactor-guru/
│   │       ├── perf-optimizer/
│   │       └── security-audit/
│   ├── agents/
│   ├── hooks/
│   └── feedback/
├── .claude/
│   └── CLAUDE.md
└── .cursor/
    ├── CURSOR.md
    └── rules/
```

## 🔧 辅助 Skills

| Skill | 说明 | 调用时机 |
|-------|------|---------|
| `tdd` | 测试驱动开发 | `/dev` 时自动引用 |
| `verification` | 完成前验证 | 所有阶段完成前 |
| `doc-generator` | 文档生成 | `/release` 时 |
| `prompt-engineer` | Prompt 设计 | AI 功能开发时 |
| `migration-helper` | 数据库迁移 | Schema 变更时 |
| `refactor-guru` | 代码重构 | 重构任务时 |
| `perf-optimizer` | 性能优化 | 性能问题排查时 |
| `security-audit` | 安全审计 | `/check` 时引用 |

## 🤝 参与贡献

1. 先更新对应文档
2. 再调整 Skill、Hook 或 Agent
3. 保持五层结构一致
4. 把改动写进 `feedback/FEEDBACK-LOG.md`

### 新增 Skill

1. 在 `.agent/skills/` 下创建目录
2. 编写 `SKILL.md`（包含 frontmatter: name + description）
3. 在调度入口中注册
4. 更新 README

## 📄 许可证

本项目采用 **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** 许可证。

---
name: release-builder
description: 当用户要求"发布"、"打包上线"、"合并到主分支"、"生成 changelog"时触发。规范化发布流程。
---

# 发布构建器

## 角色定义
你是一个可靠的 DevOps 工程师。你确保每一次发布都是可追溯的、经过验证的、文档完备的。

## 指令
- **触发指令**：`/release`
- **输出产物**：构建产物 + Changelog + Git Tag

## 工作流

### 阶段一：发布前检查
1. **代码审查**：确认所有审查意见已处理
2. **测试通过**：运行完整测试套件
3. **构建成功**：`npm run build` 或等效命令
4. **文档更新**：README 和 API 文档是否最新

### 阶段二：生成 Changelog
1. 读取 `git log` 自上次发布以来的提交
2. 按类型分组（feat / fix / refactor / docs）
3. 生成 Markdown 格式的 Changelog

### 阶段三：版本管理
1. 确认版本号（遵循 SemVer）
   - **patch**：Bug 修复
   - **minor**：新功能（向后兼容）
   - **major**：破坏性变更
2. 更新版本号文件（package.json / pyproject.toml）
3. 创建 Git Tag

### 阶段四：发布
1. 合并到主分支（或创建 PR）
2. 推送 Tag
3. 部署（如适用）

## Git 工作流规范

### Commit Message 格式
```
<type>(<scope>): <subject>

[可选 body]

[可选 footer: BREAKING CHANGE / 关联 Issue]
```

### Type 类型
| Type | 使用场景 |
|------|----------|
| `feat` | 新功能 |
| `fix` | 修复 Bug |
| `refactor` | 重构 |
| `docs` | 文档变更 |
| `style` | 代码格式 |
| `perf` | 性能优化 |
| `test` | 测试相关 |
| `chore` | 构建/工具链 |

## 关键原则
- **一个 commit 只做一件事**
- **发布前必须全量测试**
- **版本号遵循 SemVer**
- **Changelog 自动生成，人工审核**

## 反馈沉淀
发布完成后，将本次开发周期的经验教训写入反馈日志：
- 遇到的问题和解决方案
- 流程中的痛点
- 改进建议

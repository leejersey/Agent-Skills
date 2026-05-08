---
name: tdd
description: 当编写功能代码时强制使用。遵循红-绿-重构循环，先写测试再写实现。
---

# 测试驱动开发 (TDD)

## 核心循环

```
RED → GREEN → REFACTOR → COMMIT
```

1. **RED**：写一个失败的测试
2. **GREEN**：写最小代码让测试通过
3. **REFACTOR**：在测试保护下重构
4. **COMMIT**：提交

## 纪律

- 没有失败测试，**不写**实现代码
- 实现只做让当前测试通过的最小工作量
- 每个 RED→GREEN 循环后都可以 commit
- 重构不改变外部行为，测试必须一直绿

## 测试设计原则

- **一个测试验证一个行为**
- **测试名称描述行为**：`test_expired_token_returns_401`
- **AAA 结构**：Arrange（准备）→ Act（执行）→ Assert（断言）
- **边界优先**：先测边界条件，再测正常路径

# API/GUI 质量触发规则（可选增强）

目标：只在需要时启用 API 合同与 GUI 质量门禁。

## 触发 API 合同门禁
满足任一条件即触发：
- Route Result = B 或 C，且输出包含 API/接口
- Complexity = Strict
- 存在跨团队接口协作

## 触发 GUI 质量门禁
满足任一条件即触发：
- Route Result = B 或 C，且输出包含前端界面
- 用户明确提出 UI 质量要求
- Complexity = Standard/Strict 且影响关键页面

## 门禁要求
- API：输入/输出/错误码/版本策略至少覆盖关键接口。
- GUI：关键流程可用、响应式正常、无高严重缺陷。

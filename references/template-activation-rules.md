# 模板自动裁剪规则

根据 `Route Result + 复杂度模式` 自动决定需要填写的扩展块。

## 输入
- Route Result：A（分析/研究） | B（开发） | C（混合）
- Complexity：Lite | Standard | Strict

## 基线规则（所有任务）
- 仅强制填写各模板的“最小核（必填）”。
- 只有命中以下触发条件才启用“扩展块（按需）”。

## 规则优先级（冲突消解）
当同一扩展块出现多条规则冲突时，按以下顺序裁定：
1. 最小核必填
2. 全局强制启用
3. 路由/复杂度自动启用
4. 模板本地启用条件
5. 人工可选启用

说明：
- 若扩展块被“全局强制启用”命中，则模板本地“启用条件”自动视为满足。
- 除“最小核必填”外，其余扩展都允许在有记录前提下做精简或升级。

## 路由触发规则
- Route A：
  - 推荐扩展：`problem-contract` 的数据字段、`delivery-output` 的结果扩展。
- Route B：
  - 推荐扩展：`slice-handoff` 的验证命令与依赖项。
  - 若包含 API/UI：推荐启用 `api-gui-quality-trigger`。
- Route C：
  - 推荐扩展：Route A + Route B 的扩展项。

## 复杂度触发规则
- Lite：
  - 默认仅填写最小核，不自动强制任何扩展块。
  - 仅在用户明确要求、合规要求或高风险触发时启用扩展。
- Standard：
  - 额外启用：`evidence-index` 状态说明与变更记录。
  - Route B/C 默认启用：`environment-survey-automation`、`step-verification-enforcement`。
- Strict：
  - 额外启用：`task-router` 扩展块、`step-verification` 扩展块、`delivery-output` 复现说明。
  - 默认启用：`dependency-isolation-strategy`、`packaging-validation-workflow`。

## 覆盖规则
- 若用户明确要求更简化：可降级扩展，但不得跳过“最小核（必填）”。
- 若存在高风险/合规要求：可升级扩展至 Strict 套件。
- 若存在多环境/多依赖冲突：必须启用 `dependency-isolation-strategy`。
- 若 Route A/B 的推荐扩展未启用，需在风险备注中说明原因。

## 适用性判定规则
- 只对“已启用的扩展块”执行对应门禁。
- 对不适用项统一标记 `N/A`，并记录理由与证据引用。

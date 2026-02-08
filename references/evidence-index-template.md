# 证据索引总表模板

用于统一追踪步骤、证据、门禁与结论关系。

## 最小核（必填）
## 索引表
| Step ID | Slice ID | Evidence ID | Evidence Level | Gate ID | Conclusion Ref | Source Ref | Status |
|---|---|---|---|---|---|---|---|
| S-001 | SL-001 | EV-20260209-001 | E2 | Gate-C | C-001 | SRC-001 | valid |

最小要求：
- 每个切片至少 1 条记录。
- 每个核心结论至少 1 条 `valid` 证据。

## 扩展块（按需启用）
启用条件：高风险任务、审计要求、长周期任务。
若被全局规则强制启用，则本地启用条件自动视为满足。

状态说明：
- `valid`：证据有效且可复现
- `stale`：证据过期，需要重验
- `missing`：声明存在但证据缺失
- `rejected`：证据不满足门禁要求

使用规则：
- 每个核心结论至少关联 1 条 `valid` 证据。
- 每个 Gate Pass 必须能反查到对应 Evidence ID。
- 证据状态变更时必须记录变更原因与日期。

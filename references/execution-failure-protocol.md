# 执行失败回传协议

用于下层执行引擎向上层总控返回标准失败信息。

## 标准失败码
- `SCOPE_VIOLATION`：请求或执行超出批准范围
- `VERIFY_FAIL`：验证未通过
- `EVIDENCE_MISSING`：证据缺失或证据等级不足
- `DEPENDENCY_BLOCKED`：依赖阻塞
- `ENV_MISMATCH`：环境与前置假设不一致
- `RISK_TRIGGERED`：触发高风险回退条件
- `UNKNOWN_ERROR`：未知异常

## 回传字段
- Slice ID：
- Step ID：
- Failure Code：
- Failure Summary：
- Evidence/Logs：
- Recommended Action：retry | replan | rollback | escalate
- Requires Re-Admission：yes/no
- Requires Change Control：yes/no

## 总控处理规则
- `SCOPE_VIOLATION`：立即停止执行，进入变更控制。
- `VERIFY_FAIL` / `EVIDENCE_MISSING`：先修复后重验，不允许直接关闭切片。
- `DEPENDENCY_BLOCKED` / `ENV_MISMATCH`：回到调查与计划阶段重基线。
- `RISK_TRIGGERED`：执行回滚并记录风险事件。

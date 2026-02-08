# 技能准入记录模板

用于把路由阶段的能力需求标签映射为已准入技能，并冻结执行集。

## 最小核（必填）
- Task ID：
- Capability Needs（来自 task-router）：
- Approved Skills（已准入）：
- Rejected Skills（未通过）：
- Fallback Skills（回退选项）：
- Freeze Decision：frozen

## 扩展块（按需启用）
启用条件：Complexity = Standard/Strict，或存在高风险能力缺口。
- Needs -> Skills 映射说明：
- 每项准入结论的依据（scorecard 链接）：
- 复核人/日期：
- 变更触发条件（何时需要重做准入）：

## 规则
- 执行阶段仅可使用 `Approved Skills` 和 `Fallback Skills`。
- 若发现能力缺口，必须回到治理层更新本记录。

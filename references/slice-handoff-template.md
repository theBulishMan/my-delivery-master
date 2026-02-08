# 切片交接单模板（上层 -> superpowers）

用于将已批准切片派发给执行引擎。未填写完整不得派发。

## 最小核（必填）
- 切片编号（Slice ID）：
- 切片目标（Slice Objective）：
- 范围内（In Scope，允许执行）：
- 范围外（Out of Scope，禁止扩展）：
- 验收标准（Acceptance Criteria，可测量）：
- 证据等级（Evidence Level，E1/E2/E3）：
- 回滚动作（Fallback Action，最小可执行）：

## 执行边界（必须确认）
- 是否允许改范围：no
- 是否允许改验收标准：no
- 是否允许改证据门槛：no
- 出现新增需求时处理：返回上层治理流程

## 扩展块（按需启用）
启用条件：跨阶段依赖、复杂回滚、高风险切片。
- 阶段编号（Phase ID）：
- 负责人（Owner）：
- 执行技能（Owner Skill）：
- 依赖项（Dependencies）：
- 验证命令/检查项（Verification Commands/Checks）：
- 通过标准（Pass Criteria）：
- 已知风险（Known Risks）：
- 回滚触发条件（Rollback Trigger）：
- 回滚命令/流程（Rollback Command/Procedure）：

## 结果回传（执行后必填）
- 结果（Result）：pass | fail
- 证据链接/输出（Evidence Links / Outputs）：
- 问题/阻塞（Issues / Blockers）：
- 是否需要重规划（Replan Required）：yes/no

---
name: my-delivery-master
description: 通用交付编排技能。用于复杂任务的能力发现、技能准入、原子化计划、分阶段执行与证据化验收；按约束启用模型运行时、可移植性、API/UI质量等控制模块。
---

# 我的交付大师

## 定位
- 作为统一编排层使用。
- 所有任务走同一套治理与执行协议。
- 仅在约束触发时启用控制模块。

## 核心规则（必须执行）
- 核心执行模板默认先填写“最小核（必填）”，仅在触发条件满足时填写“扩展块（按需）”。
- 模板扩展启用按自动裁剪规则执行：`references/template-activation-rules.md`。
- 机器可读裁剪规则：`references/template-activation-rules.json`。
- 最小核填写需通过质量门槛：`references/minimum-core-quality-gate.md`。
- 先完成问题合同：`references/problem-contract.md`。
- 先完成任务路由：`references/task-router.md`。
- 先选择复杂度模式：`Lite`/`Standard`/`Strict`（见 `references/universal-protocols.md`）。
- 先做环境与约束调查：`references/environment-survey-template.md`。
- 先用 `find-skills` 做能力发现并记录证据。
- 先做技能准入，冻结执行技能集。
- 先产出阶段/原子计划，再执行。
- 仅执行含 `Action -> Artifact -> Verification -> Rollback` 的原子单元。
- 完成声明按模式执行证据要求（Lite>=E2，Standard/Strict=E3）。
- 每个原子步骤未通过验证前，不得进入下一步骤。

## 三层框架
- 治理层：合同与路由 -> 调查 -> 研究 -> 准入 -> 计划 -> 变更控制。
- 执行层：由 `superpowers` 执行 `Brainstorm -> Plan -> Execute -> Review -> Finish`（每个切片循环）。
- 控制模块层：按需启用（模型/运行时、可移植性、质量）。

## 治理流程（严格顺序，1-6）
1. 问题合同
- 完成 `references/problem-contract.md`。
- 基于合同执行任务路由并记录：`references/task-router.md`。
- 目标模糊或验收不可测量时，停止推进。

2. 环境与约束调查
- 完成 `references/environment-survey-template.md`。
- 命中条件时启用环境自动采集：`references/environment-survey-automation.md`。
- 在实现前确认可行性与阻塞项。

3. 研究与能力发现
- 关键外部证据记录到 `references/source-log-template.md`。
- 同步维护证据索引总表：`references/evidence-index-template.md`。
- 能力发现回退顺序统一按 `references/skill-query-playbook.md` 执行并记录。

4. 技能准入与冻结
- 用 `references/skill-gate-scorecard.md` 评估候选技能。
- 用 `references/skill-admission-record-template.md` 记录“能力需求 -> 已准入技能”的映射。
- 冻结已批准技能与回退方案，执行中不随意新增。

5. 计划
- 用 `references/phase-atomic-template.md` 建计划。
- 选择并应用规划档位：`references/planning-profiles.md`。
- 每个原子步骤必须包含动作、产物、验证、回滚。
- 命中条件时应用依赖隔离策略：`references/dependency-isolation-strategy.md`。
- 每个切片都要填写交接单：`references/slice-handoff-template.md`。
- 失败回传按统一协议：`references/execution-failure-protocol.md`。
- 将通过准入的原子切片派发给 `superpowers` 执行。

6. 依赖与变更控制
- 冲突记录：`references/conflict-matrix-template.md`。
- 变更评估：`references/plan-change-impact-template.md`。

## 复杂度模式矩阵
| 项目 | Lite | Standard | Strict |
|---|---|---|---|
| 问题合同 | 必做 | 必做 | 必做 |
| 环境调查 | 精简版（仅阻塞项） | 完整 | 完整+硬件预算 |
| 能力发现 | 可跳过外部检索，需说明 | 建议外部检索 | 必须多源检索 |
| 技能准入 | 门槛检查 | 门槛+加权评分 | 门槛+加权评分+复核 |
| 计划粒度 | 小步即可 | 原子步骤 | 原子步骤+风险分级 |
| 质量阈值 | Lite阈值 | Standard阈值 | Strict阈值 |
| 证据等级 | 关键决策>=E1，完成>=E2 | 关键决策>=E2，完成=E3 | 关键决策=E2/E3，完成=E3 |

## 执行循环（每个切片）
1. Brainstorm
- 由 `superpowers` 在已批准切片内澄清目标、约束、失败模式。

2. Plan
- 定义一个原子单元与证据等级。

3. Execute
- 只实现已批准范围，不得自行扩范围。

4. Review
- 执行 `references/delivery-gate-checklist.md`。
- 按模式执行 `references/quality-thresholds.md`。
- 执行证据规则（`references/universal-protocols.md`）。
- 记录步骤验证日志：`references/step-verification-log-template.md`。
- 命中条件时执行验证强制检查：`references/step-verification-enforcement.md`。

5. Finish
- 仅在门禁通过后关闭切片。
- 失败则回到 Plan，若范围变化则回到 Brainstorm。

## 总控与执行引擎边界
- `my-delivery-master` 负责：范围定义、技能准入、证据门槛、变更控制、最终验收。
- `superpowers` 负责：在单个切片内循环执行并产出验证证据。
- `superpowers` 不得修改范围、验收标准、证据门槛。
- 执行中发现新增需求或能力缺口时，必须回到治理层重新走能力发现与准入。
- 派发给 `superpowers` 前必须附带切片交接单（目标、边界、验收、证据等级、回滚）。
- 执行失败必须按失败回传协议返回，不允许只返回口头描述。

## 控制模块（按约束启用）
- 模型/运行时模块：`references/model-directory-spec.md`、`references/model-update-policy.md`、`references/ai-runtime-gate.md`。
- 可移植性模块：`references/packaging-checklist.md`。
- 可移植性交付验证：`references/packaging-validation-workflow.md`。
- 质量模块：通过已准入的专业技能执行 API/UI 质量检查。
- API/GUI 触发规则：`references/api-gui-quality-trigger.md`。

规则：
- 未触发约束，不启用模块。
- 一旦启用，对应门禁全部转为必做。

## 术语统一
- 统一使用 `Execution Loop` 表示 `Brainstorm -> Plan -> Execute -> Review -> Finish`。
- 不再使用 `Execution Discipline Plane` 等别名。

## 必备产物
- 问题合同。
- 任务路由决策记录。
- 环境与约束调查。
- 研究来源日志。
- 证据索引总表。
- 技能准入记录。
- 能力需求到准入技能映射记录。
- 阶段/原子计划与变更记录。
- 切片交接单。
- 步骤验证日志。
- 每个切片的评审证据。
- 启用模块的门禁证据（如有）。
- 可选增强模块执行记录（如启用）。
- 最终交付摘要（含假设与未解风险）。
- 通用交付输出（见 `references/delivery-output-template.md`）。
- 路由最小核样例（分析/开发/混合）。

核心执行模板范围：
- `references/problem-contract.md`
- `references/task-router.md`
- `references/slice-handoff-template.md`
- `references/step-verification-log-template.md`
- `references/evidence-index-template.md`
- `references/delivery-output-template.md`

## 维护自检
- 每次改动后执行：`references/skill-regression-checklist.md`。
- 一键执行：`./scripts/self-check.sh`（脚本校验 + 清单复核提示）。

## 补充参考
- 执行引擎边界与映射：`references/superpowers-mapping.md`。
- 能力发现回退手册：`references/skill-query-playbook.md`。
- 集成原则：`references/integration-principles.md`。

## 验证纪律
- 无合同，不开工。
- 无回滚，不执行。
- 无证据，不完结。
- 无门禁通过，不进入下一阶段。
- 无步骤验证通过，不进入下一步骤。

# Superpowers 映射

将 superpowers 的执行纪律映射到本技能治理框架。

## 目的
- 保留治理层的强约束。
- 使用统一执行循环提高落地稳定性。
- 建立上层总控与下层执行引擎的边界协议。

## 映射表
| Superpowers 阶段 | 本技能对应 | 关键输出 |
|---|---|---|
| brainstorm | Execution Loop / Brainstorm | 选项与风险 |
| plan | Execution Loop / Plan | 原子切片计划 |
| execute | Execution Loop / Execute | 范围内实现 |
| review | Execution Loop / Review | 测试与回归证据 |
| finish | Execution Loop / Finish | 关闭切片或重开 |

## 集成规则
- 开始 `execute` 前，必须完成治理流程全部步骤（1-6）。
- 开始 `execute` 前，必须收到切片交接单：`references/slice-handoff-template.md`。
- 每个阶段至少跑完一次完整 `brainstorm -> finish` 循环。
- Review 失败时回到 `plan`；如发生范围变化，回到 `brainstorm`。
- 重大范围或架构变化时，必须重新基线治理产物。
- 下层执行引擎不得改写上层冻结的范围、验收标准和证据门槛。
- 出现能力缺口时，返回上层重新走 `find-skills -> skill gate -> freeze`。
- 执行失败必须按 `references/execution-failure-protocol.md` 返回失败码与处置建议。

## 节奏建议
- 日常：围绕当前切片执行循环。
- 阶段边界：执行交付门禁与量化阈值检查。
- 里程碑边界：执行一次完整就绪评审并更新交接文档。

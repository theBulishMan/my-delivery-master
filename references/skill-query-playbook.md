# 技能查询手册

用于执行能力发现，默认优先使用 `find-skills`。

## 执行顺序
- 首选：调用 `find-skills` 技能。
- 回退0：`npx skills find <关键词>`。
- 回退1：本地已安装技能清单（`$CODEX_HOME/skills`）。
- 回退2：仓库内可用技能/模板。
- 回退3：通用实现方案（必须记录风险与补偿验证）。
- 每次查询记录：查询词 -> 候选技能 -> 准入结论。

## 查询规则
- 按工作流能力查询，不按模糊项目名查询。
- 每次使用 2-4 个关键词。
- 关键能力至少准备 2 组候选查询词。
- 查询结果必须进入准入评分卡，不得直接执行。

## 通用查询模板
- 数据分析：`data analysis`, `statistics`, `visualization`, `report automation`
- 后端开发：`api contract`, `validation`, `auth`, `testing`
- 前端开发：`ui system`, `responsive`, `accessibility`, `e2e`
- AI 应用：`local model runtime`, `inference`, `benchmark`, `fallback`

## 候选过滤提示
- 优先边界清晰且有验证方法的技能。
- 拒绝缺少回退路径或使用说明不完整的技能。
- 优先可重复流程，不选一次性技巧。

## 一致性规则
- `SKILL.md` 仅保留对本手册的引用，不重复维护回退链路定义。

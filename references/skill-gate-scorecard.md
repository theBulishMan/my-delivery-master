# 技能准入评分卡

在批准任何技能前使用本表。

## 候选信息
- 技能名：
- 来源：
- 版本/标签/日期：
- 目标领域：
- 计划使用范围：

## 评分项（0-5）
- Maturity（成熟度）：是否有稳定演进历史。
- Maintenance（维护度）：近期更新与问题响应情况。
- Compatibility（兼容性）：与当前技术栈/约束是否匹配。
- Testability（可测性）：产出是否可被确定性验证。
- Documentation（文档性）：边界、使用方式、回退策略是否清晰。
- Adoption（采用信号）：是否有真实场景使用迹象。

## 硬门槛（先判定）
- Compatibility < 3：直接 `Blocked`。
- Testability < 3：直接 `Blocked`。
- 存在无法缓解的关键风险：直接 `Blocked`。

## 加权评分（通过硬门槛后）
- 权重：
  - Maturity: 0.15
  - Maintenance: 0.15
  - Compatibility: 0.25
  - Testability: 0.25
  - Documentation: 0.10
  - Adoption: 0.10
- 加权总分 = 各项分数 * 权重 之和。

## 决策规则
- `Approved (Whitelist)`：加权总分 >= 4.0。
- `Pilot (Graylist)`：3.5 <= 加权总分 < 4.0，且必须附回滚计划。
- `Blocked`：加权总分 < 3.5 或未通过硬门槛。

## 风险记录
- 主要风险：
- 冲突风险：
- 回滚动作：

## 最终决策
- 决策（Decision）：
- 负责人（Owner）：
- 日期（Date）：

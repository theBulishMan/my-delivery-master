# 步骤验证日志模板

用于记录每个原子步骤的验证结果。未记录验证结果不得进入下一步骤。

## 最小核（必填）
- 步骤编号（Step ID）：
- 动作摘要（Action Summary）：
- 输出产物（Output Artifact）：
- 验证命令/检查（Verification Command/Check）：
- 实际结果（Actual Result）：
- 结论（Pass/Fail）：
- 证据编号（Evidence ID）：

## 扩展块（按需启用）
启用条件：失败重试、多次验证、跨人协作。
若被全局规则强制启用，则本地启用条件自动视为满足。
- 切片编号（Slice ID）：
- 日期（Date）：
- 负责人（Owner）：
- 验证方法（Verification Method）：
- 预期结果（Expected Result）：
- Failure Reason（若失败）：
- Fix Action：
- 是否需要复检（Recheck Required）：yes/no

## 证据附加项（可选）
- 证据链接/输出片段（Evidence Link / Output Snippet）：

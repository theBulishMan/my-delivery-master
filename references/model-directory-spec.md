# 模型目录规范（AI 档位）

仅在 AI 项目中启用。

## 必需目录结构
- `models/<model-name>/<version>/`
- `models/<model-name>/<version>/manifest.json`
- `models/<model-name>/<version>/checksum.sha256`
- `models/<model-name>/<version>/LICENSE`
- `models/<model-name>/<version>/README.md`

## Manifest 必填字段
- `model_name`
- `version`
- `source_url`
- `source_date`
- `checksum`
- `runtime_requirements`（gpu/cpu/ram/vram）
- `quantization_or_precision`
- `compatibility_notes`

## 规则
- 生产路径禁止运行时自动下载模型。
- 首次运行与更新后都要执行 checksum 校验。
- 至少保留一个可回滚的稳定旧版本。

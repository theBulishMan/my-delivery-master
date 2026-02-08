#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> 运行技能文档规则校验"
"$ROOT_DIR/scripts/check_skill_docs.sh"

echo
echo "==> 提示：请对照以下清单做人工复核"
echo "    - references/skill-regression-checklist.md"
echo
echo "自检完成"


#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_FILE="$ROOT_DIR/SKILL.md"
README_FILE="$ROOT_DIR/README.md"
RULES_JSON="$ROOT_DIR/references/template-activation-rules.json"

errors=0
warnings=0

fail() {
  echo "[FAIL] $1"
  errors=$((errors + 1))
}

pass() {
  echo "[PASS] $1"
}

warn() {
  echo "[WARN] $1"
  warnings=$((warnings + 1))
}

check_ref_links_exist() {
  local missing=0
  while IFS= read -r ref; do
    local path="$ROOT_DIR/$ref"
    if [[ ! -f "$path" ]]; then
      fail "缺失引用文件: $ref"
      missing=1
    fi
  done < <(rg -o --no-filename "references/[a-z0-9\\-]+\\.md" "$SKILL_FILE" "$README_FILE" | sort -u)

  if [[ "$missing" -eq 0 ]]; then
    pass "SKILL.md/README.md 引用文件存在"
  fi
}

check_core_templates_have_min_core() {
  local missing=0
  while IFS= read -r ref; do
    [[ -z "$ref" ]] && continue
    local path="$ROOT_DIR/$ref"
    if [[ ! -f "$path" ]]; then
      fail "核心模板不存在: $ref"
      missing=1
      continue
    fi
    if ! rg -q "## 最小核（必填）" "$path"; then
      fail "核心模板缺少最小核: $ref"
      missing=1
    fi
  done < <(awk '
    /核心执行模板范围：/ {in_sec=1; next}
    in_sec && /^- `references\/.*\.md`$/ {
      gsub(/^- `|`$/, "", $0)
      print $0
      next
    }
    in_sec && !/^- `references\/.*\.md`$/ {in_sec=0}
  ' "$SKILL_FILE")

  if [[ "$missing" -eq 0 ]]; then
    pass "核心执行模板均包含最小核"
  fi
}

check_trigger_condition_for_optional_blocks() {
  local bad=0
  while IFS= read -r file; do
    if rg -q "^## 扩展块（按需" "$file"; then
      if ! rg -q "启用条件：" "$file"; then
        fail "扩展块缺少启用条件: ${file#$ROOT_DIR/}"
        bad=1
      fi
    fi
  done < <(rg --files "$ROOT_DIR/references" | sort)

  if [[ "$bad" -eq 0 ]]; then
    pass "扩展块均包含启用条件"
  fi
}

check_route_admission_traceability() {
  local bad=0
  if ! rg -q "能力需求标签（Capability Needs）" "$ROOT_DIR/references/task-router.md"; then
    fail "task-router 缺少 Capability Needs"
    bad=1
  fi
  if ! rg -q "Capability Needs（来自 task-router）" "$ROOT_DIR/references/skill-admission-record-template.md"; then
    fail "skill-admission-record 缺少 Capability Needs 输入"
    bad=1
  fi
  if ! rg -q "Capability Needs 与 Approved Skills" "$ROOT_DIR/references/minimum-core-quality-gate.md"; then
    fail "minimum-core-quality-gate 缺少映射追溯门槛"
    bad=1
  fi
  if ! rg -q "skill-admission-record-template.md" "$SKILL_FILE"; then
    fail "SKILL.md 未接入 skill-admission-record-template.md"
    bad=1
  fi
  if [[ "$bad" -eq 0 ]]; then
    pass "Capability Needs -> Approved Skills 可追溯"
  fi
}

check_no_day_based_constraints() {
  local bad=0
  # 仅拦截“执行粒度/推进规则”的按天约束，忽略日期字段与否定描述
  if rg -n "(原子步骤粒度|执行|推进|约束).*(\\bday(s)?\\b|[0-9]+(\\.[0-9]+)? ?天)|按天(执行|推进|粒度)" \
      "$ROOT_DIR/references" "$SKILL_FILE" \
    | rg -v "日期|Date|Access Date|Owner/date|Request Date|source_date|不出现必须按天数执行"; then
    fail "发现按天执行约束表达"
    bad=1
  fi
  if [[ "$bad" -eq 0 ]]; then
    pass "未发现按天执行约束"
  fi
}

check_machine_readable_rules() {
  if [[ ! -f "$RULES_JSON" ]]; then
    fail "缺少机器可读规则文件: references/template-activation-rules.json"
    return
  fi
  if ! jq -e '.' "$RULES_JSON" >/dev/null; then
    fail "template-activation-rules.json 不是合法 JSON"
    return
  fi
  local bad=0
  for key in version input baseline rule_priority conflict_resolution applicability_rules route_rules complexity_rules override_rules extension_catalog; do
    if ! jq -e ".${key}" "$RULES_JSON" >/dev/null; then
      fail "template-activation-rules.json 缺少字段: $key"
      bad=1
    fi
  done
  while IFS= read -r f; do
    [[ -z "$f" ]] && continue
    if [[ ! -f "$ROOT_DIR/$f" ]]; then
      fail "extension_catalog 引用不存在: $f"
      bad=1
    fi
  done < <(jq -r '.extension_catalog[]?.file' "$RULES_JSON")

  if [[ "$bad" -eq 0 ]]; then
    pass "机器可读规则文件有效且引用完整"
  fi
}

check_rule_priority_consistency() {
  local bad=0
  if ! rg -q "## 规则优先级（冲突消解）" "$ROOT_DIR/references/template-activation-rules.md"; then
    fail "template-activation-rules.md 缺少规则优先级章节"
    bad=1
  fi
  local count
  count="$(jq -r '.rule_priority | length' "$RULES_JSON" 2>/dev/null || echo 0)"
  if [[ "$count" -ne 5 ]]; then
    fail "template-activation-rules.json rule_priority 数量不是 5"
    bad=1
  fi
  if ! jq -e '.conflict_resolution.global_force_overrides_local_condition == true' "$RULES_JSON" >/dev/null; then
    fail "template-activation-rules.json 缺少全局强制覆盖本地条件声明"
    bad=1
  fi
  if [[ "$bad" -eq 0 ]]; then
    pass "模板裁剪优先级规则一致"
  fi
}

check_discovery_fallback_consistency() {
  local bad=0
  if ! rg -q "references/skill-query-playbook.md" "$SKILL_FILE"; then
    fail "SKILL.md 未引用 skill-query-playbook 作为回退链路真源"
    bad=1
  fi
  if rg -q "回退0：" "$SKILL_FILE"; then
    fail "SKILL.md 仍内嵌回退链路定义，应由 skill-query-playbook 单点维护"
    bad=1
  fi
  for pattern in "首选：调用 \`find-skills\` 技能" "回退0：" "回退1：" "回退2：" "回退3："; do
    if ! rg -q "$pattern" "$ROOT_DIR/references/skill-query-playbook.md"; then
      fail "skill-query-playbook 缺少回退项: $pattern"
      bad=1
    fi
  done
  if [[ "$bad" -eq 0 ]]; then
    pass "能力发现回退链路一致"
  fi
}

check_quality_applicability_rules() {
  local file="$ROOT_DIR/references/quality-thresholds.md"
  local bad=0
  for pattern in "适用性（Applicability）规则" "N/A.*不计入失败" "applicable"; do
    if ! rg -q "$pattern" "$file"; then
      fail "quality-thresholds 缺少适用性规则字段: $pattern"
      bad=1
    fi
  done
  if [[ "$bad" -eq 0 ]]; then
    pass "质量阈值包含适用性与 N/A 规则"
  fi
}

check_orphan_references_warn() {
  local whitelist=(
    "references/example-analysis-minimal.md"
    "references/example-dev-minimal.md"
    "references/example-hybrid-minimal.md"
  )
  local refs
  refs="$(
    {
      rg -o --no-filename "references/[a-z0-9\\-]+\\.md" "$SKILL_FILE" "$README_FILE" "$ROOT_DIR"/scripts/*.sh 2>/dev/null || true
      echo "references/template-activation-rules.json"
      jq -r '.extension_catalog[]?.file' "$RULES_JSON" 2>/dev/null || true
    } | sort -u
  )"
  while IFS= read -r full; do
    local f="${full#$ROOT_DIR/}"
    [[ -z "$f" ]] && continue
    if ! grep -qx "$f" <<<"$refs"; then
      local ignored=0
      for w in "${whitelist[@]}"; do
        if [[ "$f" == "$w" ]]; then
          ignored=1
          break
        fi
      done
      if [[ "$ignored" -eq 0 ]]; then
        warn "可能的孤立文档（未被主流程/脚本/规则引用）: $f"
      fi
    fi
  done < <(rg --files "$ROOT_DIR/references" | sort)
  pass "孤立文档扫描完成（样例白名单已排除）"
}

check_ref_links_exist
check_core_templates_have_min_core
check_trigger_condition_for_optional_blocks
check_route_admission_traceability
check_no_day_based_constraints
check_machine_readable_rules
check_rule_priority_consistency
check_discovery_fallback_consistency
check_quality_applicability_rules
check_orphan_references_warn

if [[ "$errors" -ne 0 ]]; then
  echo
  echo "文档校验失败: $errors 项"
  exit 1
fi

echo
if [[ "$warnings" -ne 0 ]]; then
  echo "文档校验告警: $warnings 项（不阻断）"
  echo
fi
echo "文档校验通过"

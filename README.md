# my-delivery-master

通用交付编排技能，用于复杂任务的治理、执行与证据化验收。

## 结构
- `SKILL.md`：主技能定义
- `agents/openai.yaml`：展示元数据
- `references/`：协议、检查表、模板与样例

## 能力
- 治理优先的任务编排
- 通用任务路由（分析/开发/混合）
- 技能发现与准入门禁
- 上层总控与下层执行引擎协同（superpowers）
- 证据驱动的执行与验收
- 可复现的交付纪律

## 使用方式
- 默认只填“最小核（必填）”。
- 命中触发条件时再填“扩展块（按需）”。
- 参考 `references/template-activation-rules.md` 自动裁剪模板。
- 机器可读规则见 `references/template-activation-rules.json`。
- 能力发现链路见 `references/skill-query-playbook.md`。
- 执行引擎映射见 `references/superpowers-mapping.md`。
- 集成原则见 `references/integration-principles.md`。
- 修改技能后执行 `references/skill-regression-checklist.md` 自检。
- 一键自检命令：`./scripts/self-check.sh`。

## 安装到 Codex
发布到 GitHub 后，可按下面方式安装。

### 方式 1：git clone 到 skills 目录（推荐）
```bash
mkdir -p "$CODEX_HOME/skills"
git clone <YOUR_GITHUB_REPO_URL> "$CODEX_HOME/skills/my-delivery-master"
```

### 方式 2：已在本地仓库，创建软链接
```bash
mkdir -p "$CODEX_HOME/skills"
ln -s "/Users/chenwenjie/Desktop/vscode/my-delivery-master" "$CODEX_HOME/skills/my-delivery-master"
```

### 安装后验证
```bash
cd "$CODEX_HOME/skills/my-delivery-master"
./scripts/self-check.sh
```

若校验通过，`my-delivery-master` 就能被 Codex 识别并调用。

#!/usr/bin/env bash
# publish.sh — Creator Skills Toolkit (bundle) 本地发布打包
#   ① 交互填 marketplace.json + sales-page.md
#   ② .gitignore + git init + 首次提交
#   ③ 打印推 GitHub 命令(不自动 push)
set -euo pipefail
cd "$(dirname "$0")"

echo "=== Creator Skills Toolkit (bundle) — 本地发布打包 ==="
echo "只做本地操作,不会替你 push 到 GitHub。"; echo

command -v git >/dev/null 2>&1 || { echo "ERROR: 需要 git。macOS: brew install git" >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "ERROR: 需要 python3。" >&2; exit 1; }

if ! git config user.name >/dev/null 2>&1 || ! git config user.email >/dev/null 2>&1; then
  echo "提示:git 没配 user.name/email。commit 失败跑:git config --global user.name '...' / user.email '...'"; echo
fi

read -rp "你的 GitHub handle (例: octocat): " GH_HANDLE
read -rp "显示名 owner.name (例: Jane Doe): " OWNER_NAME
read -rp "销售页 checkout link (回车跳过): " CHECKOUT_URL
GH_HANDLE="${GH_HANDLE:-}"; OWNER_NAME="${OWNER_NAME:-}"; CHECKOUT_URL="${CHECKOUT_URL:-}"
[[ -z "$GH_HANDLE" || -z "$OWNER_NAME" ]] && { echo "ERROR: handle 和显示名必填。" >&2; exit 1; }
OWNER_URL="https://github.com/${GH_HANDLE}"; echo "→ owner = ${OWNER_NAME} / ${OWNER_URL}"; echo

python3 - "$OWNER_NAME" "$OWNER_URL" <<'PY'
import json, sys, pathlib
name, url = sys.argv[1], sys.argv[2]
p = pathlib.Path(".claude-plugin/marketplace.json")
m = json.loads(p.read_text()); m["owner"]["name"] = name; m["owner"]["url"] = url
p.write_text(json.dumps(m, indent=2, ensure_ascii=False) + "\n"); print("✓ marketplace.json owner 已填")
PY

if [[ -n "$CHECKOUT_URL" ]]; then
  python3 - "$CHECKOUT_URL" <<'PY'
import sys, pathlib
url = sys.argv[1]; p = pathlib.Path("sales-page.md")
if p.exists():
    t = p.read_text(); old = "Add your Stripe / Gumroad / Lemon Squeezy checkout link here."
    if old in t: p.write_text(t.replace(old, url)); print("✓ sales-page.md checkout 已填")
    else: print("(sales-page 占位符没找到,跳过)")
PY
fi

cat > .gitignore <<'EOF'
__pycache__/
*.pyc
.DS_Store
EOF
echo "✓ .gitignore 已写"

git init -q 2>/dev/null || true
git add .
if git diff --cached --quiet; then echo "(无新改动)"; else git commit -q -m "Initial release: Creator Skills Toolkit v1.0.0"; echo "✓ 首次提交完成"; fi
git branch -M main 2>/dev/null || true

cat <<EOF

================ 本地全部完成 ================

推到 GitHub(二选一):
【A】gh CLI: gh repo create creator-skills-bundle --public --source=. --push
【B】手动: github.com 建空仓 creator-skills-bundle →
     git remote add origin git@github.com:${GH_HANDLE}/creator-skills-bundle.git
     git push -u origin main

推之前校验: claude plugin validate .

买家安装(一行装两个 skill):
    /plugin marketplace add ${GH_HANDLE}/creator-skills-bundle
    /plugin install creator-skills-toolkit@creator-skills-marketplace

完整步骤见 PUBLISH-CHECKLIST.md。
EOF

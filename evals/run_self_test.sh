#!/usr/bin/env bash
# helper self-test harness
set -u
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_DIR="$REPO_DIR/skills/helper"
BIN_HELPER="$REPO_DIR/bin/helper"
VALIDATOR="${QUICK_VALIDATE:-$HOME/.agents/skills/skill-creator/scripts/quick_validate.py}"
PASS=0
FAIL=0

ok()   { PASS=$((PASS+1)); echo "  PASS  $1"; }
bad()  { FAIL=$((FAIL+1)); echo "  FAIL  $1"; }

echo "=============================================================="
echo " helper self-test"
echo "=============================================================="

echo "[1/4] skill-creator quick_validate.py"
if [ -f "$VALIDATOR" ]; then
  if OUT="$(python3 "$VALIDATOR" "$SKILL_DIR" 2>&1)"; then
    ok "quick_validate.py passed: $OUT"
  else
    bad "quick_validate.py failed: $OUT"
  fi
else
  echo "  SKIP  quick_validate.py not found at $VALIDATOR"
fi

echo "[2/4] Required files check"
MISSING=0
for f in \
  "$REPO_DIR/README.md" \
  "$REPO_DIR/README-zh.md" \
  "$REPO_DIR/LICENSE" \
  "$BIN_HELPER" \
  "$SKILL_DIR/SKILL.md" \
  "$SKILL_DIR/references/hub_stats.example.json" \
  "$REPO_DIR/evals/trigger-eval-set.json"; do
  if [ ! -s "$f" ]; then
    echo "    missing or empty: $f"
    MISSING=$((MISSING+1))
  fi
done
[ "$MISSING" -eq 0 ] && ok "all 7 required files exist and are non-empty" || bad "$MISSING missing/empty files"

echo "[3/4] CLI syntax & sandbox smoke test"
TMP_SANDBOX="$(mktemp -d)"
trap 'rm -rf "$TMP_SANDBOX"' EXIT
cp "$SKILL_DIR/references/hub_stats.example.json" "$TMP_SANDBOX/hub_stats.json"
echo '{"entries":[{"path":"'"$TMP_SANDBOX/skills"'","include_only":["helper"]}]}' > "$TMP_SANDBOX/skills.json"
mkdir -p "$TMP_SANDBOX/skills"

mkdir -p "$TMP_SANDBOX/.agents/my-skills/frontend-visual/hallmark"
printf '%s\n' "---" "name: hallmark" "description: test" "---" > "$TMP_SANDBOX/.agents/my-skills/frontend-visual/hallmark/SKILL.md"

if python3 -m py_compile "$BIN_HELPER" \
   && HELPER_HUB_STATS="$TMP_SANDBOX/hub_stats.json" HELPER_SKILLS_JSON="$TMP_SANDBOX/skills.json" python3 "$BIN_HELPER" >/dev/null \
   && OUT_JIT="$(HELPER_HUB_STATS="$TMP_SANDBOX/hub_stats.json" HELPER_SKILLS_JSON="$TMP_SANDBOX/skills.json" python3 "$BIN_HELPER" idea-refine 精炼这个 方案 含空格 2>&1)" \
   && printf '%s' "$OUT_JIT" | grep -q "📝 透传任务 Prompt: 精炼这个 方案 含空格" \
   && HOME="$TMP_SANDBOX" HELPER_HUB_STATS="$TMP_SANDBOX/hub_stats.json" HELPER_SKILLS_JSON="$TMP_SANDBOX/skills.json" AGENTS_HOME="~/.agents" python3 "$BIN_HELPER" hallmark >/dev/null 2>&1 \
   && [ -L "$TMP_SANDBOX/.agents/skills/hallmark" ] \
   && ! python3 "$BIN_HELPER" expand >/dev/null 2>&1; then
  ok "CLI menu, ~/ expansion mount, expand guard & 3-part prompt forwarding passed in sandbox"
else
  bad "CLI smoke test failed"
fi

echo "[4/4] Baseline reset in sandbox"
if HELPER_HUB_STATS="$TMP_SANDBOX/hub_stats.json" HELPER_SKILLS_JSON="$TMP_SANDBOX/skills.json" AGENTS_HOME="$TMP_SANDBOX" python3 "$BIN_HELPER" reset >/dev/null; then
  ok "sandbox reset succeeded"
else
  bad "sandbox reset failed"
fi

echo "--------------------------------------------------------------"
echo "Summary: PASS=$PASS FAIL=$FAIL"
[ "$FAIL" -eq 0 ]

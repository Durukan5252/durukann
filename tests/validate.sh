#!/usr/bin/env bash
# Validation for the durukann marketplace. Run from anywhere; checks are sequential.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "== claude plugin validate (marketplace)"
claude plugin validate .
echo "== claude plugin validate (plugin)"
claude plugin validate plugins/durukann-video

echo "== manifest assertions"
M=.claude-plugin/marketplace.json
jq -e '.name == "durukann"' "$M" >/dev/null
jq -e '[.plugins[].name] | sort == ["durukann-video","hyperframes"]' "$M" >/dev/null
jq -e '.plugins[] | select(.name=="hyperframes") | .source == {"source":"github","repo":"heygen-com/hyperframes"}' "$M" >/dev/null
jq -e '.name == "durukann-video"' plugins/durukann-video/.claude-plugin/plugin.json >/dev/null

echo "== make-video skill assertions"
S=plugins/durukann-video/skills/make-video/SKILL.md
H=plugins/durukann-video/skills/make-video/references/house-style.md
test -f "$S"
test -f "$H"
sed -n '1,/^---$/p;' "$S" >/dev/null
grep -q '^name: make-video$' "$S"
grep -E '^description:' "$S" | grep -q 'Short'
grep -E '^description:' "$S" | grep -q 'explainer'
for pat in '1080x1920' '1920x1080' '/hyperframes:hyperframes' 'claude plugin install hyperframes@durukann' 'claude plugin marketplace add durukan5252/durukann' 'videos/<slug>' '<slug>-2' 'house-style.md' 'check' 'one question' 'propose a cut'; do
  grep -qF -- "$pat" "$S" || { echo "SKILL.md missing: $pat"; exit 1; }
done
for pat in Fonts Colours Captions Pacing; do
  grep -qF -- "$pat" "$H" || { echo "house-style.md missing: $pat"; exit 1; }
done

echo "== README assertions"
R=README.md
for pat in 'claude plugin marketplace add durukan5252/durukann' 'claude plugin install durukann-video@durukann' 'claude plugin install hyperframes@durukann' '/make-video' 'https://github.com/heygen-com/hyperframes' 'Apache-2.0' 'MIT' 'house-style.md' 'bash tests/validate.sh'; do
  grep -qF -- "$pat" "$R" || { echo "README.md missing: $pat"; exit 1; }
done

echo "== LICENSE assertions"
[ -f LICENSE ] || { echo "LICENSE missing"; exit 1; }
grep -qF "MIT License" LICENSE || { echo "LICENSE is not MIT"; exit 1; }

echo ALL PASS

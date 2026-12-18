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

echo ALL PASS

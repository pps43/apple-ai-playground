#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=true
fi

run_cmd() {
  echo "+ $*"
  if [[ "$DRY_RUN" == false ]]; then
    "$@"
  fi
}

if ! command -v npx >/dev/null; then
  echo "Error: npx not found. Install Node.js 18+ first."
  exit 1
fi

echo "Curated starter skills (inspect upstream repos before running without --dry-run):"
run_cmd npx skills add https://github.com/twostraws/swiftui-agent-skill --skill swiftui-pro
run_cmd npx skills@latest add https://github.com/avdlee/swift-concurrency-agent-skill --skill swift-concurrency
run_cmd npx skills add https://sosumi.ai

echo ""
echo "Optional extras (run manually as needed):"
echo "  npx skills@latest add https://github.com/avdlee/swiftui-agent-skill --skill swiftui-expert-skill"
echo "  npx skills add CharlesWiltgen/Axiom -a codex -g"
echo "  npx skills add dpearson2699/swift-ios-skills"
echo "  npx skills add conorluddy/ios-simulator-skill"

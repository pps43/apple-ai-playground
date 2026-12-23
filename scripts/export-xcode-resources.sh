#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCAL_DIR="$ROOT_DIR/.local"
SKILLS_DIR="$LOCAL_DIR/xcode-skills"
DOCS_LINK="$LOCAL_DIR/xcode-docs"

mkdir -p "$LOCAL_DIR"

XCODE_DOCS_SRC="/Applications/Xcode.app/Contents/PlugIns/IDEIntelligenceChat.framework/Versions/A/Resources/AdditionalDocumentation"
if [[ -d "$XCODE_DOCS_SRC" ]]; then
  ln -sfn "$XCODE_DOCS_SRC" "$DOCS_LINK"
  echo "✓ Linked Xcode AdditionalDocumentation -> .local/xcode-docs"
else
  echo "• AdditionalDocumentation not found at $XCODE_DOCS_SRC"
fi

if xcrun --find mcpbridge >/dev/null 2>&1; then
  echo "==> Exporting Xcode built-in agent skills to .local/xcode-skills"
  xcrun agent skills export --replace-existing "$SKILLS_DIR"
  echo "✓ Exported Xcode skills -> .local/xcode-skills"
else
  echo "• xcrun mcpbridge/agent not found (requires Xcode 26.3+)"
fi

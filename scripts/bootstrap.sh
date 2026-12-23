#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Checking Apple developer toolchain"
command -v swift >/dev/null || { echo "Error: swift not found"; exit 1; }
swift --version

if command -v xcodebuild >/dev/null; then
  xcodebuild -version
else
  echo "Warning: xcodebuild not found (Swift Package builds still work if toolchain is installed)."
fi

if xcrun --find mcpbridge >/dev/null 2>&1; then
  echo "✓ Xcode MCP bridge available: $(xcrun --find mcpbridge)"
else
  echo "• Xcode MCP bridge not found (requires Xcode 26.3+)"
fi

if command -v node >/dev/null; then
  echo "✓ Node.js available: $(node --version) (needed for npx-based MCPs/skills)"
else
  echo "• Node.js not found (install Node 18+ for MobileBuildMCP, Sosumi, and npx skills)"
fi

if command -v xcodegen >/dev/null; then
  echo "✓ XcodeGen available: $(xcodegen --version)"
else
  echo "• XcodeGen not installed (optional: brew install xcodegen)"
fi

echo ""
echo "==> Running Swift package tests"
swift test

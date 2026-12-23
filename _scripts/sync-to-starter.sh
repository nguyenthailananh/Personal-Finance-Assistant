#!/usr/bin/env bash
# Chép skill, rule, hook, settings.json, .mcp.json (Figma MCP) sang repo mẫu ba-ai-workspace-starter (cùng thư mục cha).
# Dùng: bash _scripts/sync-to-starter.sh [đường-dẫn-repo-mẫu]
# Không chép CLAUDE.md, README, docs/ — các file đó riêng cho từng repo.
set -euo pipefail
cd "$(dirname "$0")/.."
DST="${1:-../ba-ai-workspace-starter}"
[ -d "$DST/.claude" ] || { echo "❌ Không thấy repo mẫu tại: $DST"; exit 1; }

for d in skills rules hooks; do
  rm -rf "$DST/.claude/$d"
  cp -r ".claude/$d" "$DST/.claude/$d"
done
cp .claude/settings.json "$DST/.claude/settings.json"
cp .mcp.json "$DST/.mcp.json"
cp _scripts/check-before-push.sh "$DST/_scripts/check-before-push.sh"
cp _scripts/render-diagrams.js "$DST/_scripts/render-diagrams.js"
cp _scripts/render-testcases.js "$DST/_scripts/render-testcases.js"
cp _scripts/render-preview.js "$DST/_scripts/render-preview.js"
cp _scripts/render-export.js "$DST/_scripts/render-export.js"
cp _scripts/render-wireframes.js "$DST/_scripts/render-wireframes.js"

echo "✅ Đã đồng bộ sang $DST. Thay đổi:"
git -C "$DST" status --short .claude _scripts 2>/dev/null || true

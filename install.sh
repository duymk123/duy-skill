#!/usr/bin/env bash
# Install duy-skill and the two plugins it works with. Safe to run again.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$here/skills/duy-skill/SKILL.md"
dest_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/duy-skill"
dest="$dest_dir/SKILL.md"
market="claude-plugins-official"

if ! command -v claude >/dev/null 2>&1; then
  echo "Chưa thấy lệnh 'claude'. Cài Claude Code trước rồi chạy lại: https://code.claude.com/docs/en/setup" >&2
  exit 1
fi

installed="$(claude plugin list --json)"
if ! claude plugin marketplace list --json | grep -q "\"$market\""; then
  claude plugin marketplace add "anthropics/$market"
fi

for plugin in superpowers mattpocock-skills; do
  if grep -q "\"$plugin@" <<<"$installed"; then
    echo "Đã có $plugin, bỏ qua."
  else
    claude plugin install "$plugin@$market"
  fi
done

mkdir -p "$dest_dir"
if [ -f "$dest" ] && ! cmp -s "$src" "$dest"; then
  backup="$dest.bak-$(date +%Y%m%d%H%M%S)"
  cp "$dest" "$backup"
  echo "Đã lưu bản cũ: $backup"
fi
cp "$src" "$dest"

echo "Xong. Mở phiên Claude Code mới rồi gõ: /duy-skill"

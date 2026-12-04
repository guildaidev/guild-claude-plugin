#!/bin/sh
# Builds the OpenAI plugin ZIP: this folder plus the skills and icon from
# ../claude, which stay the single source for both providers.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out=${1:-"$here/guild-openai.zip"}
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp -R "$here/.codex-plugin" "$here/.mcp.json" "$stage/"
cp -R "$here/../claude/skills" "$stage/skills"
mkdir "$stage/assets"
cp "$here/../claude/.claude-plugin/icon.png" "$stage/assets/icon.png"
rm -f "$out"
(cd "$stage" && zip -qr "$out" .)
echo "$out"

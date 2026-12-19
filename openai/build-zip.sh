#!/bin/bash
# Builds the OpenAI submission zip from committed HEAD. Usage: openai/build-zip.sh [output-dir]
set -euo pipefail

repo=$(cd "$(dirname "$0")/.." && pwd)
out=$(cd "${1:-$HOME/Desktop}" && pwd)
work=$(mktemp -d)

git -C "$repo" archive HEAD playbook-mcp | tar -x -C "$work"

plugin="$work/playbook-mcp"
mkdir "$plugin/assets"
cp "$repo/openai/icon.png" "$plugin/assets/icon.png"
jq '.extensions["com.openai"].interface += {composerIcon: "./assets/icon.png", logo: "./assets/icon.png"}' \
  "$plugin/plugin.json" > "$work/plugin.json"
mv "$work/plugin.json" "$plugin/plugin.json"

zip_path="$out/playbook-plugin-openai-$(jq -r .version "$plugin/plugin.json").zip"
cd "$work"
# -FS drops entries left in an existing zip of the same version.
zip -qrX -FS "$zip_path" playbook-mcp
echo "$zip_path"

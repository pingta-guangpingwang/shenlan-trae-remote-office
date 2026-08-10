#!/usr/bin/env bash
set -euo pipefail
: "${SHENLAN_AGENT_INTERACTION_KEY:?missing SHENLAN_AGENT_INTERACTION_KEY}"
project_root="${1:-$PWD}";runtime="${SHENLAN_TRAE_CLI:-$(command -v trae-cn || true)}";test -n "$runtime"||{ echo 'TRAE CN CLI not found' >&2;exit 1; };node -e 'if(Number(process.versions.node.split(".")[0])<20)process.exit(1)'
manifest="$(curl -fsSL https://ailishishu.com/agents/downloads/release.json)";filename="$(node -e 'const x=JSON.parse(process.argv[1]);process.stdout.write(x.filename)' "$manifest")";sha="$(node -e 'const x=JSON.parse(process.argv[1]);process.stdout.write(x.sha256)' "$manifest")"
tmp="$(mktemp -d)";trap 'rm -rf "$tmp"' EXIT;curl -fsSL "https://ailishishu.com/agents/downloads/$filename" -o "$tmp/$filename";echo "$sha  $tmp/$filename"|shasum -a 256 -c -;npm install -g "$tmp/$filename" >/dev/null
shenlan-agent setup --adapter trae --project-root "$project_root" --runtime-executable "$runtime";shenlan-agent status --adapter trae

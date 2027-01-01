#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel)"
cd "$repo_root"

claude_marketplace=".claude-plugin/marketplace.json"
codex_manifest=".codex-plugin/plugin.json"
codex_marketplace=".agents/plugins/marketplace.json"
plugin_name="ma"
status=0

for manifest in "$claude_marketplace" "$codex_manifest" "$codex_marketplace"; do
  if [[ ! -f "$manifest" ]]; then
    echo "Missing plugin manifest: $manifest" >&2
    status=1
  fi
done

if [[ "$status" -ne 0 ]]; then
  exit "$status"
fi

# Claude Code loads only the skill domains its marketplace entry lists.
while IFS= read -r domain_dir; do
  if ! grep -Fq "\"./$domain_dir\"" "$claude_marketplace"; then
    echo "$claude_marketplace: skill domain './$domain_dir' is not listed in the '$plugin_name' entry" >&2
    status=1
  fi
done < <(find skills -mindepth 1 -maxdepth 1 -type d | sort)

listed_domains="$(grep -Eo '"\./skills/[^"]+"' "$claude_marketplace" | tr -d '"' || true)"

while IFS= read -r listed_domain; do
  [[ -z "$listed_domain" ]] && continue

  if [[ ! -d "$listed_domain" ]]; then
    echo "$claude_marketplace: listed skill domain does not exist '$listed_domain'" >&2
    status=1
  fi
done <<< "$listed_domains"

# Codex scans skills/ recursively, so its manifest needs only the root path.
if ! grep -Fq '"skills": "./skills/"' "$codex_manifest"; then
  echo "$codex_manifest: expected \"skills\": \"./skills/\"" >&2
  status=1
fi

for manifest in "$claude_marketplace" "$codex_manifest" "$codex_marketplace"; do
  if ! grep -Fq "\"name\": \"$plugin_name\"" "$manifest"; then
    echo "$manifest: no plugin named '$plugin_name'" >&2
    status=1
  fi
done

if [[ "$status" -ne 0 ]]; then
  exit "$status"
fi

echo "Plugin manifest check passed."

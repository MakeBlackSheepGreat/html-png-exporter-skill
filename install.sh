#!/usr/bin/env bash
set -euo pipefail

agent="${1:-codex}"
skill_name="html-png-exporter"
source_dir="${SOURCE_PATH:-$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)}"
home_dir="${HOME:-}"

if [[ -z "$home_dir" || "$home_dir" == "/" ]]; then
  echo "HOME is not set to a safe user directory." >&2
  exit 1
fi

copy_skill() {
  local destination="$1"

  if [[ ! -f "$source_dir/SKILL.md" ]]; then
    echo "Missing required skill runtime item: $source_dir/SKILL.md" >&2
    exit 1
  fi

  if [[ ! -d "$source_dir/references" ]]; then
    echo "Missing required skill runtime item: $source_dir/references" >&2
    exit 1
  fi

  rm -rf "$destination"
  mkdir -p "$destination"
  cp "$source_dir/SKILL.md" "$destination/"
  cp -R "$source_dir/references" "$destination/"

  if [[ -d "$source_dir/agents" ]]; then
    cp -R "$source_dir/agents" "$destination/"
  fi

  echo "Installed $skill_name: $destination"
}

install_for() {
  case "$1" in
    codex)
      copy_skill "$home_dir/.codex/skills/$skill_name"
      ;;
    claude)
      copy_skill "$home_dir/.claude/skills/$skill_name"
      ;;
    opencode)
      copy_skill "$home_dir/.config/opencode/skills/$skill_name"
      ;;
    agents)
      copy_skill "$home_dir/.agents/skills/$skill_name"
      ;;
    *)
      echo "Unknown agent: $1" >&2
      echo "Use one of: codex, claude, opencode, agents, all" >&2
      exit 1
      ;;
  esac
}

if [[ "$agent" == "all" ]]; then
  install_for codex
  install_for claude
  install_for opencode
  install_for agents
else
  install_for "$agent"
fi

echo "Done. Restart the target agent if it does not discover the skill immediately."

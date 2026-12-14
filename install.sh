#!/usr/bin/env bash
# Run from the project where you want to use Swarm Mode. No npm required.
set -eu

case "${1:-codex}" in
  codex) agent_dir=.agents ;;
  claude-code) agent_dir=.claude ;;
  *) printf 'Pick codex or claude-code.\n' >&2; exit 2 ;;
esac

root=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
source_dir="$root/skills/swarm-mode"
target="$agent_dir/skills/swarm-mode"
for file in SKILL.md references/engineering-checks.md; do
  if [[ ! -f "$source_dir/$file" || -L "$source_dir/$file" ]]; then
    printf 'Missing skill files. Get the whole Swarm Mode repository first.\n' >&2
    exit 1
  fi
done

if [[ -L "$agent_dir" || -L "$agent_dir/skills" ]]; then
  printf 'Not installing through a linked folder: %s/skills\n' "$agent_dir" >&2
  exit 1
fi

mkdir -p -- "$agent_dir/skills"
if ! mkdir -- "$target" 2>/dev/null; then
  printf 'Could not create %s. If it already exists, nothing was overwritten.\n' "$target" >&2
  exit 1
fi
mkdir -- "$target/references"
cp -- "$source_dir/SKILL.md" "$target/SKILL.md"
cp -- "$source_dir/references/engineering-checks.md" "$target/references/engineering-checks.md"
printf 'Installed in %s. Start a new %s session in this folder.\n' "$target" "${1:-codex}"

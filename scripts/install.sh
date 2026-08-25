#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 codex | claude | path <skills-directory>" >&2
  exit 2
}

if [ "$#" -lt 1 ]; then
  usage
fi

script_dir="$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
skill_dir="$(CDPATH='' cd -- "${script_dir}/.." && pwd)"

case "$1" in
  codex)
    [ "$#" -eq 1 ] || usage
    target_root="${HOME}/.agents/skills"
    ;;
  claude)
    [ "$#" -eq 1 ] || usage
    target_root="${HOME}/.claude/skills"
    ;;
  path)
    [ "$#" -eq 2 ] || usage
    target_root="$2"
    ;;
  *)
    usage
    ;;
esac

if [ ! -f "${skill_dir}/SKILL.md" ]; then
  echo "SKILL.md not found in ${skill_dir}" >&2
  exit 1
fi

mkdir -p "${target_root}"
destination="${target_root}/agent-roster"

if [ -L "${destination}" ]; then
  current_target="$(readlink "${destination}")"
  if [ "${current_target}" = "${skill_dir}" ]; then
    echo "agent-roster is already installed at ${destination}"
    exit 0
  fi
  echo "Refusing to replace existing symlink: ${destination}" >&2
  exit 1
fi

if [ -e "${destination}" ]; then
  echo "Refusing to replace existing path: ${destination}" >&2
  exit 1
fi

ln -s "${skill_dir}" "${destination}"
echo "Installed agent-roster at ${destination}"

#!/usr/bin/env bash
# Tests for scripts/install.sh. Runs in a temporary HOME; touches nothing else.
set -uo pipefail

repo="$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
install="${repo}/scripts/install.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT
fails=0
pass() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
expect() {  # expect <name> <wanted exit code> <command...>
  local name="$1" want="$2"; shift 2
  "$@" >"${tmp}/out" 2>&1
  local got=$?
  if [ "${got}" -eq "${want}" ]; then pass "${name}"; else fail "${name} (exit ${got}, wanted ${want}): $(cat "${tmp}/out")"; fi
}

expect "no argument prints usage" 2 bash "${install}"
expect "unknown target prints usage" 2 bash "${install}" nowhere
expect "path without a directory prints usage" 2 bash "${install}" path
expect "codex with an extra argument prints usage" 2 bash "${install}" codex extra

HOME="${tmp}/home" expect "claude installs" 0 bash "${install}" claude
link="${tmp}/home/.claude/skills/agent-roster"
if [ -L "${link}" ] && [ "$(readlink "${link}")" = "${repo}" ]; then pass "claude link points at the repo"; else fail "claude link points at the repo"; fi
HOME="${tmp}/home" expect "second claude install is a no-op" 0 bash "${install}" claude

HOME="${tmp}/home" expect "codex installs" 0 bash "${install}" codex
[ -L "${tmp}/home/.agents/skills/agent-roster" ] && pass "codex link exists" || fail "codex link exists"

expect "path installs" 0 bash "${install}" path "${tmp}/custom"
[ -f "${tmp}/custom/agent-roster/SKILL.md" ] && pass "SKILL.md readable through the link" || fail "SKILL.md readable through the link"

mkdir -p "${tmp}/taken-link"; ln -s "${tmp}/other" "${tmp}/taken-link/agent-roster"
expect "refuses to replace a foreign symlink" 1 bash "${install}" path "${tmp}/taken-link"
[ "$(readlink "${tmp}/taken-link/agent-roster")" = "${tmp}/other" ] && pass "foreign symlink left as it was" || fail "foreign symlink left as it was"

mkdir -p "${tmp}/taken-dir/agent-roster"; echo keep >"${tmp}/taken-dir/agent-roster/file"
expect "refuses to replace an existing folder" 1 bash "${install}" path "${tmp}/taken-dir"
[ "$(cat "${tmp}/taken-dir/agent-roster/file")" = keep ] && pass "existing folder left as it was" || fail "existing folder left as it was"

echo
if [ "${fails}" -eq 0 ]; then echo "all install tests passed"; else echo "${fails} install test(s) failed"; exit 1; fi

#!/usr/bin/env bash
# Claude Code PostToolUse hook (config/agents/claude/settings.json): checks the file Claude just
# edited and hands problems back to it (exit 2 sends stderr to Claude). Checks only, except Rust,
# which rustfmt rewrites as `cargo fmt` would. No nixfmt: it reformats whole files, and this repo
# aligns `=` by hand. Tools that aren't installed are skipped.
set -uo pipefail

file="$(jq -r '.tool_input.file_path // empty')"
[[ -f $file ]] || exit 0

case "$file" in
  *.nix)
    command -v nix-instantiate >/dev/null || exit 0
    out="$(nix-instantiate --parse "$file" 2>&1 >/dev/null)" || { echo "$out" >&2; exit 2; }
    ;;
  *.rs)
    command -v rustfmt >/dev/null || exit 0
    # rustfmt alone assumes the 2015 edition: take the crate's (or its workspace's) from the
    # nearest Cargo.toml that sets one
    edition=2021 dir="$(dirname "$file")"
    while [[ $dir != / && $dir != . ]]; do
      e="$(sed -nE 's/^edition *= *"([0-9]+)".*/\1/p' "$dir/Cargo.toml" 2>/dev/null | head -n1)"
      [[ -n $e ]] && { edition=$e; break; }
      dir="$(dirname "$dir")"
    done
    out="$(rustfmt --edition "$edition" "$file" 2>&1)" || { echo "$out" >&2; exit 2; }
    ;;
  *)
    # Shell scripts, by extension or a sh/bash shebang (zsh files are skipped: shellcheck can't
    # parse them)
    first="$(head -n1 "$file")"
    re='^#!.*[/ ](ba)?sh( |$)'
    [[ $file == *.sh || $file == *.bash || $first =~ $re ]] || exit 0
    command -v shellcheck >/dev/null || exit 0
    out="$(shellcheck -x "$file" 2>&1)" || { echo "$out" >&2; exit 2; }
    ;;
esac

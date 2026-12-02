#!/usr/bin/env bash
# Claude Code status line (config/agents/claude/settings.json): host · dir (branch) · model · context
# used. The host comes first: the same setup runs on the Mac and on Linux boxes.
IFS=$'\t' read -r dir model pct < <(jq -r '[
  .workspace.current_dir,
  .model.display_name,
  (.context_window.used_percentage // 0 | floor)
] | @tsv')
branch="$(git -C "$dir" branch --show-current 2>/dev/null)"
home='~'   # a variable: bash 3.2 (macOS /bin/bash) keeps the backslash of a literal \~
printf '%s · %s%s · %s · %s%% context' "$(hostname -s)" "${dir/#"$HOME"/$home}" "${branch:+ ($branch)}" "$model" "$pct"

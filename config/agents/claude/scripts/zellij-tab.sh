#!/usr/bin/env bash
# Claude Code hook (config/agents/claude/settings.json): `mark` puts ● in front of the zellij tab
# Claude runs in while it waits for me (Stop, Notification), `clear` takes it off once I answer
# (UserPromptSubmit, PostToolUse). `mark` also starts `watch` in the background, which takes it off
# as soon as I switch to that tab (keys or mouse): zellij can't run a script on a tab switch, so
# `watch` asks it once a second. No ● when I'm already on the tab. Targets the tab by ID, so it
# works while I'm on another tab; needs zellij 0.45+.

# `mark` also rings the bell, for the zellij sessions above this one, e.g. the Mac's, whose tab
# runs `ssh <server>` into the server's zellij that Claude is in. A hook can't rename a tab in
# another session, but each zellij passes a bell up to the terminal it runs in, and the tabs it
# passes through get zellij's own " [!]" until I switch to them. So: ● on Claude's tab, " [!]"
# on every parent tab (Claude's own gets both). Rung even when I'm on Claude's tab, since its
# parent tab may be in the background, and outside zellij (Claude on a server over plain ssh
# from a tab of the Mac's zellij). Ghostty, at the top, makes no sound (its default
# bell-features): it bounces the dock while unfocused and puts 🔔 in the title until I type.
# Hooks run without a controlling terminal: write to the first ancestor's (Claude's) instead.
# `ps` shows `?` (Linux) or `??` (macOS) for none, else `pts/3` or `ttys004`.
if [[ $1 == mark ]]; then
  pid=$PPID tty=
  while [[ -z $tty || $tty == '?'* ]] && ((pid > 1)); do
    read -r tty pid < <(ps -o tty=,ppid= -p "$pid") || break
  done
  [[ -n $tty && $tty != '?'* ]] && printf '\a' >"/dev/$tty"
fi

# The rest needs zellij: nothing to rename outside it
[[ -n ${ZELLIJ_PANE_ID:-} ]] || exit 0

# A plain text character (U+25CF, in every style of JetBrains Mono), not the 🔴 emoji: the tab
# bar draws a bell-flashing tab in bold pink and a nested session's tabs in italic, and in some
# of those styles Ghostty showed the 🔴 as a pink box. ● takes the tab's text colour instead.
mark='● '
# Exists while the tab is marked; `watch` stops once it's gone
state="${TMPDIR:-/tmp}/claude-zellij-${ZELLIJ_SESSION_NAME:-}-$ZELLIJ_PANE_ID"
# `clear` runs after every tool call: skip the zellij calls unless this tab is marked
[[ $1 == clear && ! -e $state ]] && exit 0

# The tab Claude's pane is in now, its name, and whether it's the tab I'm on (active=true)
lookup() {
  IFS=$'\t' read -r tab name < <(zellij action list-panes --tab --json | jq -r --argjson id "$ZELLIJ_PANE_ID" \
    '.[] | select(.id == $id and (.is_plugin | not)) | [.tab_id, .tab_name] | @tsv')
  active=$(zellij action list-tabs --state --json | jq -r --argjson tab "${tab:--1}" \
    '.[] | select(.tab_id == $tab) | .active')
}

unmark() {
  [[ $name == "$mark"* ]] && zellij action rename-tab --tab-id "$tab" "${name#"$mark"}"
  rm -f "$state"
}

lookup
[[ -n $tab ]] || { rm -f "$state"; exit 0; }

case $1 in
  mark)
    [[ $active == true ]] && exit 0
    [[ $name == "$mark"* ]] || zellij action rename-tab --tab-id "$tab" "$mark$name"
    # One watcher per mark: Notification often fires while the tab is still marked from Stop
    if [[ ! -e $state ]]; then
      touch "$state"
      # Off the hook's stdout/stderr, or Claude waits for the watcher to end
      "$0" watch </dev/null >/dev/null 2>&1 &
    fi
    ;;
  clear)
    unmark
    ;;
  watch)
    while sleep 1 && [[ -e $state ]]; do
      lookup
      # Pane closed or session gone: nothing left to unmark
      [[ -n $tab ]] || { rm -f "$state"; break; }
      [[ $active == true ]] && { unmark; break; }
    done
    ;;
esac
exit 0

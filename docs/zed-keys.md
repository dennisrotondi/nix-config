# Zed keys — a checklist by tier

Tick keys off as they become automatic. Zed runs in vim mode here (`config/zed/settings.json`).

> Vim mode is active. Vim bindings override defaults.
> Notation: `cmd` = ⌘, `alt` = ⌥, `ctrl` = ^, `shift` = ⇧

---

## Tier 1 — Must Learn (use every session)

> Master these first. Everything else builds on them.

### Vim Modes
- [ ] `i` — Insert before cursor
- [ ] `a` — Insert after cursor
- [ ] `o` — New line below + insert
- [ ] `O` — New line above + insert
- [ ] `I` — Insert at first non-whitespace
- [ ] `A` — Insert at end of line
- [ ] `Esc` / `ctrl-[` — Return to Normal mode
- [ ] `v` — Visual mode
- [ ] `V` — Visual Line mode
- [ ] `ctrl-v` — Visual Block mode

### Basic Navigation (Normal mode)
- [ ] `h` `j` `k` `l` — Left / Down / Up / Right
- [ ] `w` — Next word start
- [ ] `b` — Previous word start
- [ ] `e` — Next word end
- [ ] `W` `B` `E` — Same but ignoring punctuation
- [ ] `0` — Start of line
- [ ] `$` — End of line
- [ ] `^` — First non-whitespace
- [ ] `gg` — Top of file
- [ ] `G` — Bottom of file
- [ ] `{` `}` — Previous / Next paragraph
- [ ] `ctrl-d` — Scroll half-page down
- [ ] `ctrl-u` — Scroll half-page up

### Core Editing (Normal mode)
- [ ] `u` — Undo
- [ ] `ctrl-r` — Redo
- [ ] `x` — Delete character right
- [ ] `dd` — Delete line
- [ ] `cc` — Change line
- [ ] `yy` / `Y` — Yank (copy) line
- [ ] `p` — Paste after
- [ ] `P` — Paste before
- [ ] `d{motion}` — Delete with motion (e.g. `dw`, `d$`)
- [ ] `c{motion}` — Change with motion (e.g. `cw`, `ci"`)
- [ ] `y{motion}` — Yank with motion (e.g. `yiw`)
- [ ] `.` — Repeat last change

### Text Objects (after `d`, `c`, `y`, `v`)
- [ ] `iw` / `aw` — Inner / Around word
- [ ] `i"` / `a"` — Inner / Around double quotes
- [ ] `i'` / `a'` — Inner / Around single quotes
- [ ] `i(` / `a(` or `ib`/`ab` — Inner / Around parentheses
- [ ] `i{` / `a{` or `iB`/`aB` — Inner / Around curly braces
- [ ] `i[` / `a[` — Inner / Around square brackets
- [ ] `i<` / `a<` — Inner / Around angle brackets
- [ ] `it` / `at` — Inner / Around XML/HTML tag
- [ ] `ip` / `ap` — Inner / Around paragraph
- [ ] `ia` / `aa` — Inner / Around function argument
- [ ] `if` / `af` — Inner / Around function/method
- [ ] `ic` / `ac` — Inner / Around class
- [ ] `ie` / `ae` — Entire file

### Search
- [ ] `/` — Search forward
- [ ] `?` — Search backward
- [ ] `n` — Next match
- [ ] `N` — Previous match
- [ ] `*` — Search word under cursor (forward)
- [ ] `#` — Search word under cursor (backward)

### File Operations (cmd-based, always available)
- [ ] `cmd-s` — Save file
- [ ] `cmd-shift-s` — Save As
- [ ] `cmd-p` — Open file finder
- [ ] `cmd-shift-f` — Search in project
- [ ] `cmd-shift-h` — Search and replace in project
- [ ] `cmd-w` — Close active tab
- [ ] `cmd-z` — Undo
- [ ] `cmd-shift-z` — Redo

---

## Tier 2 — Very Important (use multiple times per day)

### Code Navigation
- [ ] `gd` — Go to definition
- [ ] `gD` — Go to declaration
- [ ] `gy` — Go to type definition
- [ ] `gI` — Go to implementation
- [ ] `ctrl-]` — Go to definition (vim classic)
- [ ] `ctrl-o` — Jump back
- [ ] `ctrl-i` — Jump forward
- [ ] `grr` — Find all references
- [ ] `grn` — Rename symbol
- [ ] `gra` — Code actions
- [ ] `K` / `gh` — Hover documentation
- [ ] `g.` — Toggle code actions

### In-file & Project Search
- [ ] `cmd-f` — In-file search
- [ ] `cmd-g` — Next search match
- [ ] `cmd-shift-g` — Previous search match
- [ ] `cmd-shift-o` — File outline (symbols)
- [ ] `cmd-t` — Project-wide symbols
- [ ] `ctrl-g` — Go to line number

### Diagnostics & Hunks
- [ ] `]d` / `[d` — Next / Previous diagnostic
- [ ] `]c` / `[c` — Next / Previous git hunk
- [ ] `cmd-shift-m` — Open diagnostics panel

### Commenting
- [ ] `gc{motion}` — Toggle line comments
- [ ] `gcc` — Toggle comment on current line
- [ ] `gb{motion}` — Toggle block comments
- [ ] `cmd-/` — Toggle comment (non-vim)

### Indenting
- [ ] `>` / `<` — Indent / Outdent (with motion)
- [ ] `>>` / `<<` — Indent / Outdent current line
- [ ] `>` / `<` — Indent / Outdent (visual selection)
- [ ] `=` — Auto-indent (with motion or selection)
- [ ] `cmd-shift-i` — Format entire file
- [ ] `cmd-]` / `cmd-[` — Indent / Outdent (non-vim)

### Tabs & Panes
- [ ] `]b` / `[b` — Next / Previous tab
- [ ] `]B` / `[B` — Last / First tab
- [ ] `cmd-{` / `cmd-}` — Previous / Next tab
- [ ] `ctrl-1..9` — Activate tab by number
- [ ] `cmd-\` — Split pane right
- [ ] `ctrl-w v` — Split vertical
- [ ] `ctrl-w s` — Split horizontal
- [ ] `ctrl-w h/j/k/l` — Move to pane left/down/up/right
- [ ] `ctrl-w w` — Cycle panes
- [ ] `ctrl-w q` / `ctrl-w c` — Close pane

### Terminal
- [ ] `ctrl-\`` — Toggle terminal panel
- [ ] `ctrl-~` — New terminal

### AI Inline Assist
- [ ] `ctrl-enter` — Inline AI assist (in editor)
- [ ] `cmd-?` — Toggle AI panel
- [ ] `cmd-shift-e` — Toggle project panel / reveal file

---

## Tier 3 — Important (use regularly)

### Find & Replace in File
- [ ] `cmd-alt-f` — Open file search with replace
- [ ] `cmd-d` — Select next occurrence of word
- [ ] `cmd-shift-l` — Select all occurrences
- [ ] `cmd-k cmd-d` — Skip and select next occurrence
- [ ] `gn` / `gN` — Select next / previous match
- [ ] `gl` / `gL` — Add cursor at next / previous match
- [ ] `ga` — Select all matches

### Multi-cursor
- [ ] `cmd-d` — Add cursor at next match
- [ ] `cmd-alt-up` — Add cursor above
- [ ] `cmd-alt-down` — Add cursor below
- [ ] `cmd-shift-l` — Add cursor at all matches

### Line Operations
- [ ] `J` — Join lines
- [ ] `gJ` — Join lines without spaces
- [ ] `alt-up` / `alt-down` — Move line up / down
- [ ] `alt-shift-up` / `alt-shift-down` — Duplicate line up / down
- [ ] `cmd-shift-k` — Delete line
- [ ] `D` — Delete to end of line
- [ ] `C` — Change to end of line
- [ ] `S` — Substitute entire line
- [ ] `s` — Substitute character (delete + insert)
- [ ] `r` — Replace single character
- [ ] `R` — Enter replace mode

### Folding
- [ ] `za` — Toggle fold
- [ ] `zA` — Toggle fold recursively
- [ ] `zc` — Fold
- [ ] `zC` — Fold recursively
- [ ] `zo` — Unfold
- [ ] `zO` — Unfold recursively
- [ ] `zM` — Fold all
- [ ] `zR` — Unfold all
- [ ] `zf` — Fold selected range
- [ ] `cmd-k cmd-0` — Fold all
- [ ] `cmd-k cmd-j` — Unfold all

### Scroll / View
- [ ] `zt` — Scroll cursor to top
- [ ] `zz` — Scroll cursor to center
- [ ] `zb` — Scroll cursor to bottom
- [ ] `ctrl-f` — Page down
- [ ] `ctrl-b` — Page up
- [ ] `ctrl-e` / `ctrl-y` — Scroll line down / up
- [ ] `H` / `M` / `L` — Cursor to top / middle / bottom of screen

### Surround
- [ ] `ys{motion}{char}` — Add surround (e.g. `ysiw"`)
- [ ] `yss{char}` — Surround current line
- [ ] `cs{old}{new}` — Change surround
- [ ] `ds{char}` — Delete surround

### Marks & Jumps
- [ ] `m{a-z}` — Set mark
- [ ] `'{mark}` — Jump to mark line
- [ ] `` `{mark} `` — Jump to mark position

### f/t Navigation
- [ ] `f{char}` — Find char forward on line
- [ ] `F{char}` — Find char backward on line
- [ ] `t{char}` — Till char forward on line
- [ ] `T{char}` — Till char backward on line
- [ ] `;` — Repeat find forward
- [ ] `,` — Repeat find backward

### Bracket / Section Navigation
- [ ] `%` — Jump to matching bracket/quote
- [ ] `]]` / `[[` — Next / Previous section start
- [ ] `][` / `[]` — Next / Previous section end
- [ ] `]m` / `[m` — Next / Previous method
- [ ] `[r` / `]r` — Previous / Next reference
- [ ] `[(` / `])` — Jump to unmatched paren
- [ ] `[{` / `]}` — Jump to unmatched brace

---

## Tier 4 — Advanced (power user, less frequent)

### Macros
- [ ] `q{register}` — Start recording macro
- [ ] `q` — Stop recording
- [ ] `@{register}` — Replay macro
- [ ] `Q` — Replay last recording
- [ ] `{N}@{reg}` — Replay macro N times

### Registers
- [ ] `"{register}` — Use register for next yank/delete/paste
- [ ] `ctrl-r {register}` — Paste from register (insert mode)

### Increment / Decrement
- [ ] `ctrl-a` — Increment number
- [ ] `ctrl-x` — Decrement number
- [ ] `g ctrl-a` — Increment with step (visual)
- [ ] `g ctrl-x` — Decrement with step (visual)

### Case Conversion
- [ ] `~` — Toggle case of character
- [ ] `gu{motion}` — Lowercase
- [ ] `gU{motion}` — Uppercase
- [ ] `g~{motion}` — Toggle case
- [ ] `u` (visual) — Lowercase selection
- [ ] `U` (visual) — Uppercase selection

### Exchange
- [ ] `cx{motion}` — Mark region to exchange
- [ ] `cxx` — Mark current line to exchange
- [ ] `cxc` — Clear exchange marks

### Replace with Register
- [ ] `gR{motion}` — Replace motion with register content
- [ ] `grR` (visual) — Replace selection with register

### Shell Command
- [ ] `!{motion}` — Filter motion through shell command
- [ ] `!!` — Filter current line
- [ ] `!` (visual) — Filter selection

### Indent Objects
- [ ] `ii` — Inner indent block
- [ ] `iI` / `aI` — Indent block including lines below

### Window Management
- [ ] `ctrl-w >` / `<` — Resize pane right / left
- [ ] `ctrl-w +` / `-` — Resize pane up / down
- [ ] `ctrl-w _` — Maximize pane
- [ ] `ctrl-w =` — Reset pane sizes
- [ ] `ctrl-w x` — Swap with adjacent pane
- [ ] `ctrl-w H/J/K/L` — Move pane to edge
- [ ] `shift-escape` — Toggle zoom (fullscreen pane)

### Syntax-Aware Selection
- [ ] `[x` / `]x` — Expand / Shrink syntax selection
- [ ] `cmd-ctrl-left` / `cmd-ctrl-right` — Shrink / Expand syntax node

---

## Tier 5 — Situational / Specialized

### Git Panel
- [ ] `ctrl-shift-g` — Toggle git panel focus
- [ ] `ctrl-g ctrl-g` — Fetch
- [ ] `ctrl-g up` — Push
- [ ] `ctrl-g down` — Pull
- [ ] `cmd-y` — Stage and next hunk
- [ ] `cmd-shift-y` — Unstage and next hunk
- [ ] `cmd-alt-z` — Restore / discard hunk
- [ ] `cmd-alt-y` — Toggle staged
- [ ] `cmd-enter` (git panel) — Commit
- [ ] `cmd-shift-enter` (git panel) — Amend
- [ ] `x` (git panel) — Toggle staged (vim-style)
- [ ] `gB` — Blame hover

### Debugger
- [ ] `f4` — Start debug
- [ ] `f5` — Rerun / Continue
- [ ] `shift-f5` — Stop debug
- [ ] `f7` — Step over
- [ ] `f11` — Step into
- [ ] `shift-f11` — Step out
- [ ] `f9` — Toggle breakpoint
- [ ] `cmd-shift-d` — Toggle debug panel

### AI / Agent Panel
- [ ] `cmd-?` — Toggle agent panel
- [ ] `cmd-n` (agent) — New thread
- [ ] `cmd-enter` (agent) — Send message / continue
- [ ] `cmd-shift-h` (agent) — Open history
- [ ] `cmd-alt-k` — Toggle thinking mode
- [ ] `cmd->` — Add selection to thread
- [ ] `ctrl-enter` — Inline assist (in editor)

### File Manager Pane
- [ ] `cmd-shift-e` — Toggle project panel focus
- [ ] `j` / `k` — Down / Up in tree
- [ ] `h` — Collapse entry
- [ ] `l` — Expand entry
- [ ] `%` — New file
- [ ] `d` — New directory
- [ ] `shift-r` — Rename
- [ ] `shift-d` — Delete
- [ ] `v` — Open in vertical split
- [ ] `o` — Open in horizontal split
- [ ] `-` — Go to parent directory

### Miscellaneous Zed
- [ ] `cmd-shift-p` — Command palette
- [ ] `cmd-,` — Open settings
- [ ] `cmd-alt-,` — Open settings file
- [ ] `cmd-k cmd-s` — Open keymap
- [ ] `cmd-k cmd-t` — Theme selector
- [ ] `cmd-shift-x` — Extensions
- [ ] `cmd-b` — Toggle left sidebar
- [ ] `cmd-j` — Toggle bottom panel
- [ ] `cmd-r` — Toggle right panel
- [ ] `:` (normal mode) — Command palette (vim-style)
- [ ] `g/` — Deploy project search
- [ ] `gs` — Toggle outline panel
- [ ] `gS` — Toggle project symbols
- [ ] `tab` / `shift-tab` — Accept next / previous snippet tabstop
- [ ] `alt-tab` — Accept edit prediction
- [ ] `ctrl-space` — Show completions

### Insert Mode Helpers
- [ ] `ctrl-w` — Delete previous word
- [ ] `ctrl-u` — Delete to beginning of line
- [ ] `ctrl-r {reg}` — Insert from register
- [ ] `ctrl-o` — Temporary normal mode (one command)
- [ ] `ctrl-x ctrl-o` — Show completions (vim-style)
- [ ] `ctrl-x ctrl-a` — Inline AI assist
- [ ] `ctrl-p` / `ctrl-n` — Word completion previous / next
- [ ] `ctrl-s` — Show signature help

---

## Quick-Reference Cheatsheet

```
MOTION          OPERATOR        TEXT OBJECT      ACTION
──────────────  ──────────────  ───────────────  ────────────────
h j k l         d (delete)      iw aw (word)     u (undo)
w b e           c (change)      i" a" (quotes)   ctrl-r (redo)
0 ^ $           y (yank)        i( a( (parens)   . (repeat)
gg G            > < = (indent)  i{ a{ (braces)   / ? n N (search)
{ }             gc (comment)    if af (function)  * # (search word)
f t F T         gu gU (case)    ic ac (class)     gd (go to def)
ctrl-d/u        ys cs ds (surr) ie ae (file)      grr (references)
                                ia aa (argument)  grn (rename)

MODES: i=insert  v=visual  V=visual-line  ctrl-v=visual-block
       Esc=normal  R=replace  :=command
```

---

*Generated from `vim.json` + `default.json` for Zed editor — vim mode active.*

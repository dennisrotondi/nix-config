# Neovim Keys — Day-by-Day Plan

> Every key below was checked against this config on 2026-10-22 (LazyVim `9997009`, nvim 0.12.6,
> extras: Rust, Python, C/C++, Nix, LaTeX). Stock LazyVim keys plus `<leader>um` (rendered markdown).
>
> `<leader>` = **Space** · `<localleader>` = **`\`** · `C-x` = Ctrl+x · `A-x` = Alt+x
>
> **Importance** (1–10) = how much the set pays back per hour of practice. 10 = you can't work
> without it, 1 = look it up when needed. Don't move on until the current day feels automatic.
>
> **Mnemonic** column: the bold letters spell the key. Read [How the keys are named](#how-the-keys-are-named)
> first: most keys follow a handful of rules, so you learn the rules instead of the keys.

---

## Roadmap

| When | Set | Importance |
|------|-----|:---:|
| Before day 1 | [How the keys are named](#how-the-keys-are-named) | 9 |
| | [0. Keys Zellij takes from nvim](#0-keys-zellij-takes-from-nvim) | 10 |
| Day 1 — survive | [1. Modes, save, quit](#1-modes-save-quit) | 10 |
| | [2. Basic movement](#2-basic-movement) | 10 |
| | [3. Basic editing, undo, paste](#3-basic-editing-undo-paste) | 10 |
| | [4. Finding any key you forgot](#4-finding-any-key-you-forgot) | 9 |
| Day 2 — the grammar | [5. Operators × motions × text objects](#5-operators--motions--text-objects) | 10 |
| | [6. Comment, indent, move lines](#6-comment-indent-move-lines) | 8 |
| Day 3 — find things | [7. Find files and grep](#7-find-files-and-grep) | 10 |
| | [8. Search inside the file](#8-search-inside-the-file) | 9 |
| | [9. Inside a picker](#9-inside-a-picker) | 8 |
| Day 4 — write code | [10. LSP navigation and the jumplist](#10-lsp-navigation-and-the-jumplist) | 10 |
| | [11. Completion and snippets](#11-completion-and-snippets) | 9 |
| | [12. Fix: actions, rename, format, diagnostics](#12-fix-actions-rename-format-diagnostics) | 9 |
| Day 5 — layout | [13. Buffers](#13-buffers) | 8 |
| | [14. Windows](#14-windows) | 7 |
| | [15. File explorer](#15-file-explorer) | 7 |
| Day 6 — git | [16. Hunks in the buffer](#16-hunks-in-the-buffer) | 8 |
| | [17. Review changes (CodeDiff)](#17-review-changes-codediff) | 8 |
| | [18. Lazygit and git pickers](#18-lazygit-and-git-pickers) | 7 |
| Day 7 — move faster | [19. Flash jumps](#19-flash-jumps) | 7 |
| | [20. Treesitter jumps and selection](#20-treesitter-jumps-and-selection) | 7 |
| | [21. Extra text objects](#21-extra-text-objects) | 7 |
| Week 2 | [22. Search and replace](#22-search-and-replace) | 7 |
| | [23. Diagnostics lists, quickfix, TODOs](#23-diagnostics-lists-quickfix-todos) | 6 |
| | [24. Registers and clipboard](#24-registers-and-clipboard) | 6 |
| | [25. Macros](#25-macros) | 6 |
| | [26. Language-specific keys](#26-language-specific-keys) | 5 |
| | [27. Marks and the change list](#27-marks-and-the-change-list) | 5 |
| | [28. Terminal and sessions](#28-terminal-and-sessions) | 5 |
| When needed | [29. UI toggles](#29-ui-toggles) | 4 |
| | [30. Tabs](#30-tabs) | 3 |
| | [31. Folds](#31-folds) | 3 |
| | [32. Plugin and tool admin](#32-plugin-and-tool-admin) | 3 |

---

## How the keys are named
**Importance: 9** — ten rules that cover most of this file.

**Leader keys = `Space` + group letter + action letter.** `Space b d` = **b**uffer **d**elete.

| Group | Means | Examples |
|-------|-------|----------|
| `<leader>f` | **f**ind / **f**ile | `ff` find files, `fr` recent, `fn` new file |
| `<leader>s` | **s**earch | `sg` grep, `sk` keymaps, `sh` help |
| `<leader>b` | **b**uffer (= open file) | `bd` delete, `bo` only this one |
| `<leader>w` | **w**indow | `wd` delete, `wm` maximize |
| `<leader>c` | **c**ode | `ca` action, `cr` rename, `cf` format |
| `<leader>g` | **g**it | `gg` lazygit, `gb` blame, `gv` review |
| `<leader>gh` | **g**it **h**unk | `ghs` stage, `ghr` reset, `ghp` preview |
| `<leader>x` | problem lists (**x** marks the problems) | `xx` diagnostics, `xq` quickfix |
| `<leader>u` | **u**i toggles | `uw` wrap, `us` spell |
| `<leader>q` | **q**uit / session | `qq` quit all, `qs` restore session |
| `<leader><Tab>` | tabs | `<Tab><Tab>` new tab |

**Patterns that repeat everywhere:**

| Rule | Examples |
|------|----------|
| `]` = next, `[` = previous; the letter names the thing | `]d` **d**iagnostic, `]e` **e**rror, `]w` **w**arning, `]h` **h**unk, `]f` **f**unction, `]c` **c**lass, `]q` **q**uickfix, `]t` **t**odo, `]b` **b**uffer |
| Capital after a leader group = same thing, wider scope | `fF` / `sG` / `E` from cwd instead of project root; `ghS` / `ghR` whole file instead of one hunk |
| Doubled key = whole line | `dd` `yy` `cc` `>>` `gcc` |
| Capital operator = to end of line | `D` `C` `Y` |
| Shift = reverse direction / the other side | `n`/`N`, `f`/`F`, `t`/`T`, `o`/`O`, `p`/`P`, `/`/`?` |
| `g` + letter = **g**o somewhere | `gd` definition, `gr` references, `gi` last insert, `gv` last selection |
| `z` = view and folds (looks like folded paper) | `zz` center, `za` toggle fold |
| `i` / `a` after an operator = **i**nside / **a**round | `ciw` = change inside word |
| Read combos aloud | `dt,` = delete till comma, `yap` = yank around paragraph |

---

## 0. Keys Zellij takes from nvim
**Importance: 10** — otherwise half the vim docs you read "don't work".

Inside Zellij these never reach nvim:

| Key | Zellij does | In nvim use instead |
|-----|-------------|---------------------|
| `C-w` | Pane mode | `<leader>w` + the same key (`<leader>wv`, `<leader>wo`, `<leader>w=` …) — **w**indow |
| `C-w` in insert mode | Pane mode | `C-u` (delete to line start) or `Esc` + `db` |
| `C-b` | tmux mode | `C-u` (half page **u**p) |
| `C-g` | Lock Zellij | — (press `C-g` again to unlock) |
| `Alt 1-9`, `Alt g/e/m/s/t/d/r/u`, `PageUp` | Tabs, modes, scroll | — |

> **Escape hatch:** `C-g` locks Zellij, so *every* key goes to nvim. `C-g` again unlocks.

---

# Day 1 — Survive

**Drill:** open a file, change three words, save, quit. Use no arrow keys and no mouse.

## 1. Modes, save, quit
**Importance: 10**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `i` / `a` | **i**nsert / **a**ppend | Insert before / after cursor |
| `I` / `A` | big = at the line's edge | Insert at line start / end |
| `o` / `O` | **o**pen a line (big = above) | New line below / above, insert |
| `Esc` | escape | Back to Normal mode (also clears search highlight) |
| `v` / `V` / `C-v` | **v**isual; big = whole lines; Ctrl = block | Visual: chars / lines / block |
| `C-s` | **s**ave | Save (works in insert mode too) |
| `:w` / `:q` / `:wq` | **w**rite / **q**uit | Save / quit / both |
| `:q!` | `!` = force | Quit, throw away changes |
| `<leader>qq` | **q**uit **q**uit | Quit everything |

## 2. Basic movement
**Importance: 10**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `h j k l` | row under right hand: `h` far left, `l` far right, `j` hooks down | Left / down / up / right |
| `5j` / `12k` | count + motion | Move 5 down / 12 up (relative numbers are on: read them off the gutter) |
| `w` / `b` / `e` | **w**ord / **b**ack / **e**nd | Next word / previous word / end of word |
| `W` / `B` / `E` | big = big WORD | Same, but a "word" is anything between spaces |
| `0` / `^` / `$` | column **0** / regex start / regex end | Column 0 / first non-blank / end of line |
| `gg` / `G` / `:42` | **G**o to bottom (or to line N) | Top / bottom / line 42 |
| `{` / `}` | braces wrap a block | Previous / next empty line (paragraph) |
| `%` | match the pair | Matching bracket |
| `C-d` / `C-u` | **d**own / **u**p | Half page down / up |
| `zz` / `zt` / `zb` | `z` = view: middle / **t**op / **b**ottom | Put current line in middle / top / bottom of screen |

> In this setup `H` / `L` switch buffers, not "top / bottom of screen" as in plain vim.

## 3. Basic editing, undo, paste
**Importance: 10**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `u` / `C-r` | **u**ndo / **r**edo | Undo / redo |
| `.` | dot = "do it again" | Repeat last change ← the most valuable key in vim |
| `x` | cross it out | Delete character |
| `r{c}` | **r**eplace | Replace character with `{c}` |
| `dd` / `yy` / `cc` | doubled = whole line | Delete / copy / change line |
| `D` / `C` / `Y` | big = to end of line | Delete / change / copy to end of line |
| `p` / `P` | **p**ut (big = before) | Paste after / before |
| `J` | **J**oin | Join line below onto this one |
| `~` | the wave flips case | Toggle case |

> Yanks go straight to the system clipboard (`clipboard=unnamedplus`, OSC 52 over SSH).

## 4. Finding any key you forgot
**Importance: 9** — this is how you learn everything else.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `Space` (wait) | which-key | which-key menu: every leader key, grouped |
| `<leader>sk` | **s**earch **k**eymaps | Fuzzy-search all keymaps |
| `<leader>?` | "what's here?" | Keymaps of the current buffer only (LSP, git…) |
| `<leader>sC` | **s**earch **C**ommands | Search commands |
| `<leader>sh` | **s**earch **h**elp | Search `:help` |
| `g?` | help | Help inside CodeDiff, explorer and many plugin windows |

---

# Day 2 — The grammar

**Drill:** in any file, do 20 edits using only `ciw`, `di(`, `ca"`, `dt,`, `yap`, each followed by `.`.

## 5. Operators × motions × text objects
**Importance: 10** — learn the pattern once and you don't have to memorise the combos.

```
[count] {operator} {motion | text object}
   2        d           w          → delete 2 words
            c           i"         → change inside quotes
            y           ap         → copy paragraph
            >           3j         → indent this + 3 lines
```

| Operator | Mnemonic | Meaning |
|----------|----------|---------|
| `d` | **d**elete | Delete (cut) |
| `c` | **c**hange | Change (delete + insert) |
| `y` | **y**ank | Yank (copy) |
| `>` / `<` | arrow shows the direction | Indent / dedent |
| `=` | make it equal / tidy | Auto-indent |
| `gu` / `gU` / `g~` | **u**pper is big `U`; `~` flips | Lowercase / uppercase / toggle case |
| `gc` | **c**omment | Comment (see set 6) |

| Motion / object | Mnemonic | Meaning |
|-----------------|----------|---------|
| `w b e $ 0 ^ G gg { }` | set 2 | Any motion from set 2 |
| `f{c}` / `t{c}` | **f**ind / **t**ill | To / till character `{c}` (on this line) |
| `iw` / `aw` | **i**nside / **a**round **w**ord | Inside / around word |
| `i"` `i'` `` i` `` / `iq` | **q**uote | Inside quotes / any quote |
| `i(` `i[` `i{` `i<` / `ib` | **b**racket | Inside brackets / any bracket |
| `ip` / `ap` | **p**aragraph | Inside / around paragraph |
| `it` / `at` | **t**ag | Inside / around HTML/XML tag |

| Combos to ingrain | Read as | Action |
|-------------------|---------|--------|
| `ciw` | change inside word | Change word |
| `daw` | delete around word | Delete word + its space |
| `ci(` / `di"` | change inside parens / delete inside quotes | Change inside parens / delete inside quotes |
| `dt,` / `ct)` | delete till comma / change till paren | Delete till comma / change till `)` |
| `yap` | yank around paragraph | Copy paragraph |
| `=ip` | equalize inside paragraph | Re-indent paragraph |

## 6. Comment, indent, move lines
**Importance: 8**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `gcc` | **c**omment, doubled = line | Toggle comment on line |
| `gc{motion}` / `gc` (visual) | **c**omment + motion | Comment motion / selection, e.g. `gcip` |
| `gco` / `gcO` | **c**omment + **o**pen line (like `o` / `O`) | Add comment below / above |
| `>>` / `<<` | arrow, doubled = line | Indent / dedent line |
| `>` / `<` (visual) | arrow | Indent / dedent, selection stays |
| `A-j` / `A-k` | **A**lt + down / up | Move line or selection down / up (normal, insert, visual) |
| `]<Space>` / `[<Space>` | after / before + blank | Add empty line below / above |

---

# Day 3 — Find things

**Drill:** for one hour, open every file with `<leader><space>` or `<leader>/`, never the explorer.

## 7. Find files and grep
**Importance: 10**

"Root" = project root (LSP / `.git`); "cwd" = directory nvim was started in.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader><space>` | easiest key = most-used action | Find files (root) |
| `<leader>/` | `/` = search, project-wide | Grep (root) |
| `<leader>,` | a comma-separated list of files | Open buffers |
| `<leader>fr` | **f**ind **r**ecent | Recent files |
| `<leader>sR` | **s**earch **R**esume | Resume the last picker, where you left it |
| `<leader>sw` | **s**earch **w**ord | Grep word under cursor / selection (root) |
| `<leader>sb` | **s**earch **b**uffer | Lines in current buffer |
| `<leader>sB` | **s**earch all **B**uffers | Grep open buffers |
| `<leader>fF` / `<leader>sG` | big = cwd | Find files / grep (cwd) |
| `<leader>fg` | **f**ind **g**it files | Git-tracked files |
| `<leader>fc` | **f**ind **c**onfig | Nvim config files |
| `<leader>fp` | **f**ind **p**rojects | Projects |
| `<leader>fn` | **f**ile **n**ew | New file |

## 8. Search inside the file
**Importance: 9**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `/text` / `?text` | shift = reverse | Search forward / backward |
| `n` / `N` | **n**ext (big = reverse) | Next / previous match |
| `*` / `#` | star = this word | Search word under cursor forward / backward |
| `Esc` | escape | Clear highlight |
| `<leader>sb` | **s**earch **b**uffer | Fuzzy search lines in buffer |
| `<leader>s/` | **s**earch past `/` searches | Search history |

## 9. Inside a picker
**Importance: 8**

| Key | Mnemonic | Action |
|-----|----------|--------|
| type | — | Filter |
| `C-j` / `C-k` (or `C-n` / `C-p`) | like `j` / `k`; **n**ext / **p**revious | Down / up |
| `Enter` | — | Open |
| `C-v` / `C-s` / `C-t` | **v**ertical / **s**plit / **t**ab | Open in vertical split / split / tab |
| `Tab` | tab through picks | Multi-select |
| `C-q` | **q**uickfix | Send results to quickfix |
| `A-h` / `A-i` | **h**idden / **i**gnored | Show hidden / gitignored files |
| `A-p` | **p**review | Toggle preview |
| `C-f` | **f**orward | Scroll preview down |
| `C-c` / `Esc Esc` | cancel | Close |
| `?` | help | All picker keys |

---

# Day 4 — Write code

**Drill:** follow a call three levels deep with `gd`, come back with `C-o`, rename the symbol
with `<leader>cr`, fix a warning with `<leader>ca`.

## 10. LSP navigation and the jumplist
**Importance: 10** — `g` = **g**o.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `gd` | **g**o **d**efinition | Go to definition |
| `gr` | **g**o **r**eferences | References |
| `gI` | **g**o **I**mplementation | Implementation |
| `gy` | **g**o t**y**pe | Type definition |
| `gD` | **g**o **D**eclaration | Declaration |
| `K` | **K**now: "what is this?" | Hover docs (press again to enter the window) |
| `gK` / `C-k` (insert) | `K`'s sibling for calls | Signature help |
| `C-o` / `C-i` | **o**ut / **i**n | Jump back / forward (after `gd`, searches, `G`…) |
| `]]` / `[[` | next / previous, doubled = same word | Next / previous use of the word under cursor |
| `<leader>ss` | **s**earch **s**ymbols | Symbols in file |
| `<leader>sS` | big = whole workspace | Symbols in workspace |
| `gai` / `gao` | **g**o c**a**lls **i**n / **o**ut | Incoming / outgoing calls |

## 11. Completion and snippets
**Importance: 9**

| Key (insert mode) | Mnemonic | Action |
|-------------------|----------|--------|
| `C-n` / `C-p` (or `↓` / `↑`) | **n**ext / **p**revious | Next / previous item |
| `Enter` | — | Accept selected |
| `C-y` | **y**es | Accept (selects the first item if none selected) |
| `C-e` | **e**xit | Close menu |
| `C-Space` | summon | Open menu / toggle docs |
| `C-f` | **f**orward | Scroll docs down |
| `Tab` / `S-Tab` | next field (shift = back) | Jump to next / previous snippet field |
| `C-k` | same as `gK` | Signature help |

## 12. Fix: actions, rename, format, diagnostics
**Importance: 9** — `<leader>c` = **c**ode.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>ca` | **c**ode **a**ction | Code action (also in visual) |
| `<leader>cr` | **c**ode **r**ename | Rename symbol |
| `<leader>cf` | **c**ode **f**ormat | Format (files also format on save) |
| `<leader>cd` | **c**ode **d**iagnostic | Show diagnostic on this line |
| `]d` / `[d` | **d**iagnostic | Next / previous diagnostic |
| `]e` / `[e` | **e**rror | Next / previous error |
| `]w` / `[w` | **w**arning | Next / previous warning |
| `<leader>co` | **c**ode **o**rganize | Organize imports (when the server supports it) |
| `<leader>cA` | big = whole-file **A**ction | Source action |
| `<leader>cR` | big = **R**ename the file | Rename file (+ update imports); in Rust: code actions |
| `<leader>cl` | **c**ode **l**sp | LSP info |

---

# Day 5 — Layout

**Drill:** keep 3–4 files open as buffers and move between them only with `H`, `L`, `<leader>,`.

## 13. Buffers
**Importance: 8** — one buffer = one open file (the tabs at the top). `<leader>b` = **b**uffer.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `H` / `L` | like `h` / `l`, big = a whole file | Previous / next buffer |
| `` <leader>` `` / `<leader>bb` | **b**uffer **b**ack | Alternate buffer (toggle last two) |
| `<leader>,` | a comma-separated list | Pick from open buffers |
| `<leader>bd` | **b**uffer **d**elete | Close buffer |
| `<leader>bo` | **b**uffer **o**nly | Close all other buffers |
| `<leader>bp` / `<leader>bP` | **p**in / big = **P**urge the unpinned | Pin buffer / close all unpinned |
| `<leader>bj` | **b**uffer **j**ump | Pick buffer by letter |
| `[B` / `]B` | big = move the buffer itself | Move buffer left / right in the bar |

## 14. Windows
**Importance: 7** — `<leader>w` = **w**indow, and it stands in for `C-w` (set 0).

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>\|` / `<leader>-` | the shape of the dividing line | Split right / below |
| `C-h` `C-j` `C-k` `C-l` | Ctrl + direction | Go to window left / down / up / right |
| `<leader>wd` | **w**indow **d**elete | Close window |
| `<leader>wm` | **w**indow **m**aximize | Zoom window (toggle) |
| `<leader>wo` | **w**indow **o**nly | Close all other windows |
| `<leader>w=` | **w**indows **=** equal | Equal sizes |
| `C-↑` `C-↓` `C-←` `C-→` | Ctrl + arrow | Resize |

## 15. File explorer
**Importance: 7**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>e` / `<leader>E` | **e**xplorer (big = cwd) | Explorer (root / cwd) |
| `l` / `Enter` | right = go in | Open file / expand folder |
| `h` / `BS` | left = go out | Collapse folder / go up |
| `a` | **a**dd | Add file (end with `/` for a folder) |
| `r` / `d` | **r**ename / **d**elete | Rename / delete |
| `c` / `m` | **c**opy / **m**ove | Copy / move |
| `y` / `p` | **y**ank / **p**aste | Yank / paste file |
| `H` / `I` | **H**idden / **I**gnored | Show hidden / ignored |
| `]g` / `[g` | **g**it change | Next / previous changed file |
| `Z` | zip it all closed | Collapse all |
| `P` | **P**review | Preview |
| `?` | help | All keys |

---

# Day 6 — Git

**Drill:** make changes in two files, review with `<leader>gv`, stage one hunk, commit with `<leader>gg`.

## 16. Hunks in the buffer
**Importance: 8** — `<leader>gh` = **g**it **h**unk.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `]h` / `[h` | **h**unk | Next / previous hunk |
| `]H` / `[H` | big = the far end | Last / first hunk |
| `<leader>ghp` | **g**it **h**unk **p**review | Preview hunk inline |
| `<leader>ghs` / `<leader>ghr` | **s**tage / **r**eset | Stage / reset hunk (also on a selection) |
| `<leader>ghu` | **u**ndo stage | Undo last stage |
| `<leader>ghS` / `<leader>ghR` | big = whole file | Stage / reset whole file |
| `<leader>gb` | **g**it **b**lame | Blame line (popup) |
| `<leader>ghb` / `<leader>ghB` | **b**lame (big = whole file) | Full blame line / blame whole file |
| `<leader>ghd` | **d**iff | Diff file against index |
| `ih` | **i**nside **h**unk | Hunk text object: `vih`, `dih` |

## 17. Review changes (CodeDiff)
**Importance: 8**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>gv` | **g**it **v**iew | Open: changed files + side-by-side diff (right side is editable) |
| `]f` / `[f` | **f**ile | Next / previous file |
| `]c` / `[c` | **c**hange | Next / previous hunk |
| `-` | flip in / out of staging | Stage / unstage file |
| `S` / `U` | **S**tage / **U**nstage all | Stage all / unstage all |
| `<leader>hs` / `<leader>hu` | **h**unk **s**tage / **u**nstage | Stage / unstage hunk (note: no `g`) |
| `<leader>hr` | **h**unk **r**eset | Discard hunk |
| `X` | e**X**terminate | Discard all changes to file ⚠ |
| `<leader>e` / `<leader>b` | **e**xplorer / side**b**ar | Focus / hide file list |
| `R` / `g?` / `q` | **R**efresh / help / **q**uit | Refresh / help / close |

Commands: `:CodeDiff main...` (whole branch, PR-style), `:CodeDiff --staged`, `:CodeDiff history`.

## 18. Lazygit and git pickers
**Importance: 7**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>gg` | **g**it **g**ui | Lazygit (root); `e` opens file in this nvim, `q` back |
| `<leader>gs` | **g**it **s**tatus | Changed files, with diff preview |
| `<leader>gd` | **g**it **d**iff | All hunks |
| `<leader>gD` | big = against the remote | Diff against origin |
| `<leader>gf` | **g**it **f**ile | History of current file |
| `<leader>gl` / `<leader>gL` | **g**it **l**og (big = cwd) | Log (root / cwd) |
| `<leader>gS` | **g**it **S**tash | Stashes |
| `<leader>gB` / `<leader>gY` | **B**rowse / **Y**ank URL | Open / copy remote URL of file or selection |
| `<leader>gp` / `<leader>gi` | **p**ull requests / **i**ssues | GitHub open PRs / issues (needs `gh`) |

---

# Day 7 — Move faster

**Drill:** reach every on-screen target with `s` + 2 letters + label. Stop counting `w`s.

## 19. Flash jumps
**Importance: 7**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `s` + chars + label | **s**eek | Jump anywhere on screen |
| `S` | big = **S**yntax node | Select a whole treesitter node by label |
| `f` `F` `t` `T` | **f**ind / **t**ill (big = backward) | Labeled; press `f` again (or `;` / `,`) for next / previous match |
| `r` (after operator) | **r**emote | Remote: `yr` → jump → `iw` copies a word there, cursor stays |
| `R` (after operator / visual) | big = **R**emote by syntax | Treesitter search |
| `C-s` (while typing `/`) | **s**witch | Toggle Flash labels in search |

## 20. Treesitter jumps and selection
**Importance: 7**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `]f` / `[f` | **f**unction | Next / previous function start (`]F` `[F` = end) |
| `]c` / `[c` | **c**lass | Next / previous class start (`]C` `[C` = end); hunk in diff mode |
| `]a` / `[a` | **a**rgument | Next / previous parameter |
| `C-Space` | space = expand | Select node; press again to grow, `BS` to shrink |
| `]n` / `[n` (visual) | **n**ode | Select next / previous node |
| `]N` / `[N` (visual) | big = **N**eighbour | Select next / previous sibling |

## 21. Extra text objects
**Importance: 7** — use with any operator from set 5, e.g. `daf`, `cia`, `yio`.

| Object | Mnemonic | Meaning |
|--------|----------|---------|
| `if` / `af` | **f**unction | Function body / whole function |
| `ic` / `ac` | **c**lass | Class |
| `ia` / `aa` | **a**rgument | Argument (with comma) |
| `io` / `ao` | bl**o**ck, l**o**op | Block, if, loop |
| `iu` / `au` | **u**sage | Function call |
| `ie` | camelCas**e** part | Word part (`fooBar` → `foo`) |
| `id` | **d**igits | Digits |
| `ig` / `ag` | **g**lobal | Whole file (`yag` copies the file) |
| `ih` | **h**unk | Git hunk |
| `in(` / `il(` | **n**ext / **l**ast | Next / last `(…)` on the line: `cin"` works before the quotes |
| `g[` / `g]` | **g**o to the `[` start / `]` end | Jump to start / end of an object: `g[(` |

---

# Week 2 — Power tools

## 22. Search and replace
**Importance: 7**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>sr` | **s**earch & **r**eplace | Search & replace across the project (grug-far; also on a selection) |
| `:%s/old/new/gc` | `%` whole file, **s**ubstitute, **g**lobal, **c**onfirm | Replace in file, confirm each (live preview while typing) |
| `:s/old/new/g` (visual) | **s**ubstitute | Replace in selection |
| `*` then `cgn` + `.` `.` `.` | **c**hange **g**o-to-**n**ext | Change next match, repeat on each one you want |
| `&` | "and again" | Repeat last `:s` on this line |

## 23. Diagnostics lists, quickfix, TODOs
**Importance: 6** — `<leader>x` = **x** marks the problems.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>xx` / `<leader>xX` | all problems / big = this buffer | All diagnostics / this buffer (Trouble) |
| `<leader>sd` / `<leader>sD` | **s**earch **d**iagnostics (big = buffer) | Same, in a picker |
| `<leader>cs` | **c**ode **s**ymbols | Symbols outline (Trouble) |
| `<leader>cS` | big = **S**ymbol's uses | References / definitions panel (Trouble) |
| `<leader>xq` / `<leader>xQ` | **q**uickfix (big = in Trouble) | Quickfix list / in Trouble |
| `]q` / `[q` | **q**uickfix | Next / previous quickfix / Trouble item |
| `<leader>st` / `<leader>xt` | **t**odo | TODO / FIXME comments (picker / Trouble) |
| `]t` / `[t` | **t**odo | Next / previous TODO comment |

## 24. Registers and clipboard
**Importance: 6** — `"` = "use register…".

| Key | Mnemonic | Action |
|-----|----------|--------|
| `"0p` | register **0** = last yank | Paste last *yank* (not what `d` deleted) |
| `"_d{motion}` | `_` = the floor (black hole) | Delete without touching the clipboard |
| `"ay` / `"ap` | register **a** | Yank into / paste from register `a` |
| `C-r {reg}` | **r**egister | Insert a register in insert / command mode (`C-r "`, `C-r 0`) |
| `<leader>s"` | **s**earch registers | Browse registers |

> Over SSH: yank reaches the laptop clipboard; paste *from* the laptop with Ctrl/Cmd+Shift+V.

## 25. Macros
**Importance: 6** — reach for it when you do the same edit 3+ times.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `qa` … `q` | **q** = record (cue) | Record into register `a` / stop |
| `@a` / `@@` | play **@** register a / last | Play `a` / replay last |
| `10@a` | count | Play 10 times |
| `Q` | big **q** = replay | Replay last recorded macro |
| `:'<,'>norm @a` | **norm**al command per line | Run on every selected line |
| `@:` | play the last `:` | Repeat last `:` command |

## 26. Language-specific keys
**Importance: 5** (higher in the language you use most)

| Lang | Key | Mnemonic | Action |
|------|-----|----------|--------|
| Rust | `<leader>cR` | big = **R**ust actions | rust-analyzer code actions (grouped) |
| Rust | `:RustLsp runnables` / `:RustLsp explainError` | — | Run a target / explain error under cursor |
| Python | `<leader>cv` | **c**ode **v**irtualenv | Pick virtualenv |
| C/C++ | `<leader>ch` | **c**ode **h**eader | Switch source ↔ header |
| LaTeX | `\ll` / `\lv` | **l**atex: **l**aunch / **v**iew | Compile (continuous, toggle) / view PDF |
| LaTeX | `\le` / `\lt` / `\lc` | **e**rrors / **t**oc / **c**lean | Errors / table of contents / clean |
| LaTeX | `<leader>K` | like `K` | Package docs |

## 27. Marks and the change list
**Importance: 5**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `ma` / `` `a `` | **m**ark **a** / backtick = exact spot | Set mark `a` / jump to it |
| `mA` | big = across files | File-global mark (jump across files) |
| `` `. `` | `.` = last change (like `.` repeat) | Last change |
| `g;` / `g,` | like `;` / `,`, for changes | Older / newer change position |
| `gi` | **g**o **i**nsert | Back to the last insert spot, in insert mode |
| `gv` | **g**o **v**isual | Reselect last visual selection |
| `<leader>sm` / `<leader>sj` | **s**earch **m**arks / **j**umps | Marks / jumplist picker |
| `<leader>su` | **s**earch **u**ndo | Undo tree |

## 28. Terminal and sessions
**Importance: 5**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `C-/` | slash into a shell | Toggle floating terminal (root); same key hides it |
| `Esc Esc` (in terminal) | double escape | Normal mode, to scroll / copy |
| `<leader>ft` / `<leader>fT` | **t**erminal (big = cwd) | Terminal (root / cwd) |
| `<leader>qs` | **q** group, **s**ession | Restore session for this directory |
| `<leader>ql` | **l**ast | Restore last session |
| `<leader>qS` | big = **S**elect | Pick a session |
| `<leader>qd` | **d**on't save | Don't save this session on exit |

---

# When needed

## 29. UI toggles
**Importance: 4** — all under `<leader>u` = **u**i; which-key shows the current state.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>uw` | **w**rap | Wrap |
| `<leader>um` | **m**arkdown | Rendered markdown (in `.md` files) |
| `<leader>us` | **s**pell | Spell check |
| `<leader>uh` | **h**ints | Inlay hints |
| `<leader>ud` | **d**iagnostics | Diagnostics |
| `<leader>uf` / `<leader>uF` | **f**ormat (big = this buffer) | Format on save (global / buffer) |
| `<leader>ul` / `<leader>uL` | **l**ine numbers (big = relative) | Line numbers / relative numbers |
| `<leader>uz` / `<leader>uZ` | **z**en / **Z**oom | Zen mode / zoom |
| `<leader>ug` | **g**uides | Indent guides |
| `<leader>uC` | **C**olors | Colorscheme picker |
| `<leader>un` / `<leader>n` | **n**otifications | Dismiss / history of notifications |
| `<leader>ur` | **r**edraw | Redraw, clear highlight |

## 30. Tabs
**Importance: 3** — a tab is a layout of windows, not a file. Buffers (set 13) cover most needs.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader><Tab><Tab>` | Tab Tab = new tab | New tab |
| `<leader><Tab>]` / `<leader><Tab>[` | next / previous; **g**o **t**ab | Next / previous tab (also `gt` / `gT`) |
| `<leader><Tab>d` / `<leader><Tab>o` | **d**elete / **o**nly | Close tab / close other tabs |

## 31. Folds
**Importance: 3** — `z` looks like folded paper.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `za` | **a**lternate | Toggle fold |
| `zc` / `zo` | **c**lose / **o**pen | Close / open fold |
| `zM` / `zR` | **M**ore folding / **R**educe folding | Close / open all |
| `zj` / `zk` | down / up (like `j` / `k`) | Next / previous fold |

## 32. Plugin and tool admin
**Importance: 3**

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>l` | **l**azy | Lazy (plugins: `U` update, `S` sync) |
| `<leader>cm` | **c**ode **m**ason | Mason (LSP servers, formatters) |
| `:LazyExtras` | — | Turn LazyVim language / feature packs on and off |
| `:LazyHealth` / `:checkhealth` | — | Diagnose the setup |
| `<leader>L` | big **L** = **L**azyVim news | LazyVim changelog |
| `<leader>.` / `<leader>S` | `.` = quick note / **S**elect | Scratch buffer / pick scratch |

# nix-config

My macOS and Linux setup as one Nix flake: **nix-darwin + home-manager** on the Mac, standalone
**home-manager** on Linux, and one shared home module, so both machines get the same shell,
editor, and tools. **Catppuccin Mocha** everywhere.

zsh + zinit · starship · zellij · Neovim (LazyVim) · Zed · Ghostty · lazygit · Claude Code

![Ghostty running zellij: Neovim on the left, lazygit and the repo tree on the right, all in Catppuccin Mocha](docs/screenshot.png)

## Highlights

- **One file to make it yours.** Username, git identity, commit-signing key and checkout path
  live in a single `user` block in [`flake.nix`](flake.nix); the modules only read it from there.
  Git's `[user]` section is generated from it, so it can't drift.
- **Live links where they pay off, store copies elsewhere.** nvim, zellij, Zed, git and Claude
  Code configs are symlinks into this checkout: edits apply without a rebuild, and programs that
  write their config (lazy.nvim's lock file, Claude's `/config`) write back into the repo, where
  `git diff` shows them. Every other file is an immutable store copy. The comments in
  [`modules/home`](modules/home/default.nix) say which is which, and why.
- **Claude Code built in.** A post-edit hook that hands shellcheck, `nix-instantiate --parse`
  and rustfmt errors straight back to Claude; a status line; and a zellij hook that puts `●` on
  Claude's tab while it waits for you, even through nested zellij sessions over ssh (the bell
  travels up through each one). The LSP plugins use language servers from Nix.
- **Karabiner without per-Mac edits.** `karabiner.json` is rendered on every switch with the
  built-in keyboard's type (ANSI/ISO/JIS) read from `ioreg`, so Macs with different layouts
  share one file.
- **Declarative macOS.** Dock, Finder, key repeat, hot corners, window behaviour, and Homebrew
  apps, all in [`modules/darwin`](modules/darwin/default.nix).
- **Comments say why.** Most settings carry the reason they exist (the bug they work around,
  the default they override), so you can tell which ones you need.

## Quick start

> **Back up first.** The first switch *overwrites* whatever sits at the paths this config
> manages, with no backup: `~/.gitconfig`, `~/.zshrc`/`.zshenv`/`.zprofile`, `~/.ssh/config`,
> `~/.config/{nvim,zellij,zed,ghostty}`, `~/.claude/{settings.json,CLAUDE.md}`.

1. **Clone** to `~/nix-config` (or anywhere else; see `repo` in step 2):

   ```bash
   git clone https://github.com/dennisrotondi/nix-config.git ~/nix-config
   cd ~/nix-config
   ```

2. **Replace my values in the `user` block** at the top of `flake.nix` with yours:

   | Field | Value |
   |-------|-------|
   | `username` | Output of `whoami`. `./install` picks the outputs named after `$USER`, and refuses to run until they match |
   | `name`, `email` | Your git author identity. Consider GitHub's noreply address (Settings → Emails) to keep your real one out of a public repo |
   | `signingKey` | `null` (no signing), or the *public* half of an SSH key: the Mac signs through 1Password with it, Linux with `~/.ssh/id_ed25519`. Add it to GitHub as a *signing* key |
   | `repo` | Where you cloned this, relative to `~` (default `nix-config`) |

   Nothing in this block is secret, and nothing secret belongs in the repo: API keys and tokens
   go in `~/.zshenv.local`, which `.zshenv` loads and git never sees.

3. **Install the prerequisites.**
   - Mac: Apple Silicon (on Intel, set `system = "x86_64-darwin"` in `flake.nix`),
     [Homebrew](https://brew.sh), and [Nix](https://determinate.systems/nix-installer/)
     (`./install` prints the command if it's missing).
   - Linux: nothing; `./install` installs Nix. The desktop settings assume GNOME on Ubuntu.

4. **Run** `./install`, as yourself, without `sudo`; it asks for sudo where needed.

5. **Afterwards:**
   - Set your terminal font to **JetBrainsMono Nerd Font** (installed by Nix), or icons show as `?`.
   - Mac, for Rust: `rustup default stable && rustup component add rust-analyzer`.
   - Open `nvim` once: plugins install themselves.
   - Walk through [`docs/check.md`](docs/check.md) to verify the install.

Later rebuilds: `./install` again, or directly with
`sudo darwin-rebuild switch --flake .#<you>-macbook` (Mac) /
`home-manager switch --flake .#<you>` (Linux; `.#<you>-aarch64` on ARM).

> **Added a file?** `git add` it before rebuilding: flakes only see files git tracks
> (`./install` stages untracked files for you).

<details>
<summary><b>What needs sudo, and machines without it</b></summary>

| Step | Sudo? |
|------|-------|
| First Nix install (creates `/nix`, sets up the daemon) | Yes, once |
| nix-darwin bootstrap and every `darwin-rebuild switch` (Mac) | Yes: it activates system settings |
| `home-manager switch` (Linux) | No |

Never run `./install` itself with sudo: its `git add` would leave root-owned objects in `.git`,
so it refuses to run as root. On a Linux box where you can't get sudo at all,
[nix-portable](https://github.com/DavHau/nix-portable) runs home-manager without installing Nix:

```bash
curl -L https://github.com/DavHau/nix-portable/releases/latest/download/nix-portable-$(uname -m) > nix-portable
chmod +x nix-portable
./nix-portable nix run home-manager/release-26.05 -- switch --flake .#<you>
```

</details>

## Choices you may not want

These work as they are, but they are one person's taste.

<details>
<summary><b>macOS</b> (<code>modules/darwin/default.nix</code>)</summary>

| Setting | Now | Notes |
|---------|-----|-------|
| Homebrew casks | mactex, karabiner-elements, zed, linearmouse, notunes, ghostty, skim, codex, copilot-cli, font-sf-mono | **mactex is a multi-GB download**: drop it unless you write LaTeX |
| Homebrew brews | colima + docker (no Docker Desktop), ffmpeg, wget, rsync, arxiv_latex_cleaner | |
| Dock | Auto-hide, no recents, pinned Zed · Ghostty · Obsidian · Chrome · Skim | Obsidian and Chrome aren't installed by this config |
| Key repeat | `InitialKeyRepeat = 15`, `KeyRepeat = 2` | Faster than macOS's own fastest slider allows |
| Hot corners | Mission Control · Desktop · Launchpad · Lock Screen | |
| Finder | Hidden files and extensions shown, path bar, ⌘Q quits it | |
| Windows | Dark mode, no animations, macOS tiling off, Ctrl+⌘+drag moves windows | |
| SSH | Uses **1Password's SSH agent** (`programs.ssh` in `modules/home`) | Turn on 1Password → Settings → Developer → "Use the SSH agent", or delete the `settings."*"` block |

- `config/karabiner/karabiner.json`: Caps Lock = Esc when tapped, Ctrl when held; Right Option
  + a/o/u types ä/ö/ü. Rendered on every switch, so edit the repo file, not Karabiner's settings.
- `config/ghostty/config.ghostty`: left Option is Alt (for zellij), right Option stays Option.
- `config/linearmouse/linearmouse.json`: reversed scrolling for mice only; the trackpad stays natural.

</details>

<details>
<summary><b>Shell</b> (<code>config/zsh/.zshrc</code>)</summary>

- **zellij starts in every new terminal** (`zellij attach --create`; skipped over SSH and in
  Zed's terminal). Delete that `if` block if you don't want it.
- **Aliases replace standard commands**: `cat` → bat, `grep` → rg, `find` → fd, `top` → btop,
  `ls` → eza, and `cd` is zoxide. `rg` and `fd` take different flags from `grep`/`find`.
- **vi mode**, keeping the common Emacs keys (`Ctrl-a/e/r/p/n`).
- Secrets (API keys) go in `~/.zshenv.local`, which `.zshenv` sources and git never sees.

</details>

<details>
<summary><b>Claude Code</b> (<code>config/agents/</code>)</summary>

- `AGENTS.md` becomes `~/.claude/CLAUDE.md` (and Codex's `AGENTS.md`). It holds my rules for
  agents, e.g. no commits or pushes unless asked. Edit freely.
- `claude/settings.json`: Opus at `xhigh` effort (slower, and uses more of your plan), a set of
  official plugins, prompts before destructive git commands (force-push, `reset --hard`,
  `clean`), and the hooks above. It's a live link, so changes Claude makes show up in this repo.

</details>

<details>
<summary><b>Linux desktop</b> (<code>dconf.settings</code> in <code>modules/home</code>)</summary>

Applied on every switch, overriding GNOME Settings: dock favourites, notification banners and
alert sounds off, Caps Lock → Ctrl (tap → Esc via xcape, X11 only), purple Yaru dark theme, and
Ctrl+Alt+T opening Ghostty from **`/snap/bin/ghostty`** (`sudo snap install ghostty --classic`).

</details>

Leave alone: `home.stateVersion` and `system.stateVersion` are compatibility markers, not
versions to bump. `flake.lock` pins every tool; update with `nix flake update`.

## What's installed

| Tool | Purpose |
|------|---------|
| neovim (LazyVim), Zed | Editors, both in vim mode |
| zellij | Terminal multiplexer, keys modelled on vim's `Ctrl-w` |
| starship · zoxide · atuin · fzf | Prompt · frecent `cd` · history search · fuzzy finder |
| bat · eza · ripgrep · fd · btop | Modern `cat` · `ls` · `grep` · `find` · `top` |
| git · git-lfs · gh · lazygit | Git, GitHub CLI, TUI client |
| nil · nixfmt · statix | Nix LSP, formatter, linter |
| clangd · pyright · typescript-language-server | LSPs for Claude Code's plugins (nvim uses mason's) |
| shellcheck · jq · uv · cargo-insta | Shell linter · JSON · Python tooling · Rust snapshot tests |
| rustup, python3 (Mac) | Latest stable Rust per `rust-toolchain.toml`; Python 3.13 |
| Claude Code, Zed (Linux) | Official self-updating installers, run once by activation scripts |

## Daily use

### Shell

| Key / command | Action |
|---------------|--------|
| `Ctrl-r` | Search history (atuin) |
| `Ctrl-t` | Fuzzy-find a file into the command line |
| `Tab` | Completion menu with fzf (fzf-tab) |
| `cd <part>` | Jump to a frecent directory (zoxide) |
| `Ctrl-z` on an empty prompt | Resume the last suspended job (`Ctrl-z` in nvim, run something, `Ctrl-z` back) |
| `v` · `lg` · `z` · `za` | nvim · lazygit · zellij · zellij attach |
| `reload` | Restart the shell |

### Zellij

Panes work like vim windows: **`Ctrl-w`** then a key, one shot. Everything else is on **`Alt`**.

| Key | Action |
|-----|--------|
| `Ctrl-w` `v` / `s` | Split right / down |
| `Ctrl-w` `h/j/k/l` | Focus pane |
| `Ctrl-w` `H/J/K/L` | Move pane |
| `Ctrl-w` `c` / `q` | Close pane |
| `Ctrl-w` `_` · `z` · `f` | Fullscreen · float/embed · show floating panes |
| `Ctrl-w` `<` `>` `+` `-` | Resize (repeatable) |
| `Alt t` · `Alt 1–9` · `Alt r` | New tab · go to tab · rename tab |
| `Alt g` | Tab mode: `h/l` previous/next, `x` close, `b` break pane into a tab |
| `Alt u` / `PageUp` | Scroll mode: `j/k`, `Ctrl-d/u`, `g/G`, `/` search, `e` open in `$EDITOR`, `q` exit |
| `Alt s` | Session mode: `w` session manager, `d` detach, `k`/`j` up to / down into a nested session |
| `Alt d` | Detach |
| `Ctrl-g` · `Ctrl-q` | Lock (all keys go to the app) · quit |

```
┌──────────────────────────┬──────────────┐
│                          │  lazygit     │
│   nvim                   │  (Ctrl-w v)  │
│                          ├──────────────┤
│                          │  shell / run │
│                          │  (Ctrl-w s)  │
└──────────────────────────┴──────────────┘
```

### Neovim

Stock LazyVim, `<leader>` = Space; press it and wait for the which-key menu. Zellij owns
`Ctrl-w`, so in nvim use `<leader>w` for window commands and `Ctrl-h/j/k/l` to move.
[`docs/neovim-keys.md`](docs/neovim-keys.md) is a day-by-day plan to learn the keys that
matter, and [`docs/zed-keys.md`](docs/zed-keys.md) the same for Zed. Highlights:
`<leader>gv` reviews changes side by side (CodeDiff), `<leader>gg` opens lazygit, `<leader>um`
renders markdown.

### Keeping machines in sync

- **Tools** are pinned by `flake.lock`: `nix flake update`, commit, rebuild elsewhere.
- **nvim plugins** are pinned by `config/nvim/lazy-lock.json`: `:Lazy update` on one machine,
  commit, then `git pull` and `:Lazy restore` on the others.

## Layout

```
nix-config/
├── flake.nix                # outputs for Mac + Linux, and the `user` block
├── install                  # one command for both platforms
├── modules/
│   ├── darwin/default.nix   # macOS system settings and Homebrew
│   └── home/default.nix     # packages and dotfiles, both platforms
├── config/
│   ├── agents/              # AGENTS.md, Claude Code settings, hooks, status line
│   ├── git/config           # shared git config (identity is generated)
│   ├── nvim/                # LazyVim
│   ├── zellij/config.kdl
│   ├── zed/                 # settings, keymap, LaTeX tasks
│   ├── zsh/                 # .zshrc, .zshenv, .zprofile, starship.toml
│   └── btop, eza, ghostty, karabiner, lazygit, linearmouse
└── docs/                    # install checklist, key-learning guides
```

## Credits

- [LazyVim starter](https://github.com/LazyVim/starter) for `config/nvim` (Apache-2.0, see
  [`config/nvim/LICENSE`](config/nvim/LICENSE)).
- [Catppuccin](https://github.com/catppuccin) for the themes (MIT).
- [Jon Gjengset's agent instructions](https://github.com/jonhoo/configs/blob/master/agentic/AGENTS.md),
  which I use alongside `config/agents/AGENTS.md`.

Everything else is [MIT](LICENSE).

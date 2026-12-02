{ config, pkgs, lib, user, ... }:
let
  # A live link into this repo's config/ (user.repo in flake.nix): edits there apply at once,
  # without a rebuild, and programs that write their config (lazy.nvim's lock file, Claude's
  # /config) write back into the repo, where git diff shows it. The alternative, a plain
  # `../../config/...` source, is a read-only store copy that changes only on a rebuild.
  link = path: config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/${user.repo}/config/${path}";
in {
  imports = [
    # Overwrite whatever already sits where home-manager links a file, instead of stopping the
    # switch with "would be clobbered" (e.g. the ~/.claude/settings.json Claude Code writes if it
    # ran before the first switch). No backup: the repo copies are the ones I want. Declaring
    # these options again with this submodule merges the default into every entry, programs.* ones
    # too. xdg.configFile has its own `force`, which it passes on to home.file as set.
    (let forced = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule { config.force = lib.mkDefault true; });
    }; in {
      options.home.file = forced;
      options.xdg.configFile = forced;
    })
  ];

  home.stateVersion = "25.11";

  # Skip the home-configuration.nix(5) man page: building its options.json makes
  # newer Nix warn "derivation named 'options.json' ... without a proper context"
  manual.manpages.enable = false;
  # The `home-manager` command for switches after the first one on Linux (the first goes through
  # `nix run`, see ./install). Not on the Mac, which switches with darwin-rebuild
  programs.home-manager.enable = pkgs.stdenv.isLinux;
  home.username     = user.username;
  home.homeDirectory = if pkgs.stdenv.isDarwin
    then "/Users/${user.username}"
    else "/home/${user.username}";

  # ── Packages ────────────────────────────────────────────────────────────────
  home.packages = [
    pkgs.starship
    pkgs.zellij          # 0.45+: forwards desktop notifications, targets tabs by ID (Claude tab hook)
    pkgs.zoxide
    pkgs.atuin
    pkgs.fzf
    pkgs.bat
    pkgs.eza
    pkgs.gh
    pkgs.ripgrep
    pkgs.fd
    pkgs.git
    pkgs.git-lfs
    # Config in config/lazygit/config.yml (linked below). Not
    # programs.lazygit: it disables that same config.yml path whenever its own `settings` are
    # empty, which took our link with it (lazygit then ran without overrideGpg).
    pkgs.lazygit
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.gcc
    pkgs.gnumake
    pkgs.unzip
    pkgs.curl
    pkgs.uv
    pkgs.cargo-insta     # snapshot tests: `cargo insta test`, with any cargo (rustup's: from nix on the Mac, ~/.cargo on Linux)
    # nvim (LazyVim) and what it needs at runtime besides the above
    pkgs.neovim
    pkgs.tree-sitter     # builds treesitter parsers (nvim-treesitter needs >= 0.26.1)
    pkgs.nodejs          # mason LSPs (pyright, ...)
    pkgs.nil             # nix LSP (mason would compile it with cargo)
    pkgs.nixfmt
    pkgs.statix
    pkgs.shellcheck      # shell script linter (the Claude edit hook, config/agents/claude/scripts/check-edit.sh, runs it)
    pkgs.jq              # the Claude hooks and status line read their JSON input with it
    # Language servers for Claude Code's LSP plugins (enabledPlugins in config/agents/claude/settings.json),
    # which run them from PATH. nvim has its own copies in mason, outside PATH
    pkgs.clang-tools     # clangd (clangd-lsp)
    pkgs.pyright         # pyright-langserver (pyright-lsp)
    pkgs.typescript-language-server  # (typescript-lsp)
  ] ++ lib.optionals pkgs.stdenv.isDarwin [
    # Rust, Mac only, via rustup rather than nixpkgs: latest stable instead of the NixOS release's
    # (`rustup update`), and it follows each project's rust-toolchain.toml. Once:
    # `rustup default stable && rustup component add rust-analyzer` (LazyVim's rust extra needs it)
    pkgs.rustup
    # Python 3.13 ahead of macOS's 3.9: Claude's security-guidance plugin needs 3.10+ for its AI
    # review. Mac only: Ubuntu's python3 is new enough, and shadowing it would hide apt's Python
    # packages (ROS)
    pkgs.python3
  ] ++ lib.optionals pkgs.stdenv.isLinux [
    pkgs.zsh
    # Ghostty: the snap (default terminal in dconf.settings below), not nixpkgs'
    pkgs.wl-clipboard # nvim clipboard on Wayland
    pkgs.xclip        # nvim clipboard on X11
    # Python 3.13 under its versioned name only, for Claude's security-guidance plugin, which tries
    # python3.13 before python3: Ubuntu's python3 has no venv or pip, so the plugin can't install its
    # SDK with it. `python3` stays Ubuntu's, which ROS and other apt Python packages are imported through
    (pkgs.runCommand "python3.13" { } "mkdir -p $out/bin && ln -s ${pkgs.python313}/bin/python3.13 $out/bin/")
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = false;
    package = pkgs.direnv.overrideAttrs (_: { doCheck = false; });
  };

  # btop with Catppuccin Mocha — github.com/catppuccin/btop. btop.conf is linked below
  programs.btop = {
    enable = true;
    themes.catppuccin_mocha = ../../config/btop/catppuccin_mocha.theme;
  };

  # ~/.ssh/config — add your own host aliases here
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;   # silence the deprecated-defaults warning
    # One block per Host pattern, with OpenSSH's own directive names, e.g.
    #   settings.myserver = { HostName = "server.example.com"; User = "me"; ForwardAgent = true; };
    # 1Password holds the key on the Mac — use (and forward) its agent instead of the empty launchd one.
    # The quotes are needed: HM writes the path unquoted and it contains a space.
    settings."*" = lib.mkIf pkgs.stdenv.isDarwin {
      IdentityAgent = ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"'';
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = false;
    envExtra     = builtins.readFile ../../config/zsh/.zshenv;
    profileExtra = builtins.readFile ../../config/zsh/.zprofile;
    initContent  = builtins.readFile ../../config/zsh/.zshrc;
  };

  # ── Dotfiles ────────────────────────────────────────────────────────────────
  # `link` = live link into the repo (see the top of this file); plain `../../config/...` sources
  # are store copies and need a rebuild.
  home.file = {
    ".config/starship.toml".source = ../../config/zsh/starship.toml;
    # zellij — live link so it reloads on save: it polls the file's mtime, and a store copy
    # keeps the 1970 mtime across switches, so a switch never triggered a reload
    ".config/zellij/config.kdl".source = link "zellij/config.kdl";
    ".config/eza/theme.yml".source = ../../config/eza/theme.yml;
    ".config/btop/btop.conf".source = ../../config/btop/btop.conf;
    "${if pkgs.stdenv.isDarwin then "Library/Application Support" else ".config"}/lazygit/config.yml".source = ../../config/lazygit/config.yml;
    # nvim — live link so lazy.nvim can write lazy-lock.json back into the repo
    ".config/nvim".source              = link "nvim";
    ".config/ghostty/config".source    = ../../config/ghostty/config.ghostty;
    ".config/zed/settings.json".source = link "zed/settings.json";
    ".config/zed/keymap.json".source   = link "zed/keymap.json";
    ".config/zed/tasks.json".source    = link "zed/tasks.json";
    ".gitconfig".source                = link "git/config";
    # Agent instructions. One file for both: Claude Code (and Zed's claude-acp) read it as CLAUDE.md, Codex as AGENTS.md
    ".claude/CLAUDE.md".source         = link "agents/AGENTS.md";
    ".codex/AGENTS.md".source          = link "agents/AGENTS.md";
    # Claude Code settings. Live link: Claude writes through it (plugin installs, /config), so
    # its changes show up in git diff here
    ".claude/settings.json".source     = link "agents/claude/settings.json";
    # Its hook and status line scripts, found through the config dir so a custom CLAUDE_CONFIG_DIR works too
    ".claude/scripts".source           = link "agents/claude/scripts";

    # Git identity and commit signing, from the user block in flake.nix (config/git/config
    # includes this file). Generated rather than kept in config/git/config, so the personal
    # values have exactly one home. Signing goes through 1Password's op-ssh-sign on the Mac
    # (the key never leaves 1Password); on Linux through the plain key in ~/.ssh.
    ".config/git/identity".text = ''
      [user]
        name  = ${user.name}
        email = ${user.email}
    '' + lib.optionalString (user.signingKey != null) ''
        signingkey = ${if pkgs.stdenv.isDarwin then user.signingKey else "~/.ssh/id_ed25519.pub"}
      [gpg]
        format = ssh
      [commit]
        gpgsign = true
    '' + lib.optionalString (user.signingKey != null && pkgs.stdenv.isDarwin) ''
      [gpg "ssh"]
        program = /Applications/1Password.app/Contents/MacOS/op-ssh-sign
    '';

    # Cargo (mac only): link with Apple's cc. `cc` on PATH is nix's gcc, whose SDK has no libiconv,
    # so binaries using crates like insta failed with "ld: library not found for -liconv"
    ".cargo/config.toml" = lib.mkIf pkgs.stdenv.isDarwin {
      text = ''
        [target.aarch64-apple-darwin]
        linker = "/usr/bin/cc"
      '';
    };

    # LinearMouse (mac only): reverses scrolling for mice, the trackpad stays natural
    ".config/linearmouse/linearmouse.json" = lib.mkIf pkgs.stdenv.isDarwin {
      source = ../../config/linearmouse/linearmouse.json;
    };
  };

  # Karabiner (mac only): karabiner.json is written on every rebuild from the repo's rules plus this
  # Mac's keyboard type (ANSI/ISO/JIS, read from its built-in keyboard), so Macs with different
  # layouts share the repo file. A real file, not a link: Karabiner doesn't notice changes to a
  # symlinked karabiner.json. Changes made in Karabiner's settings are lost on the next rebuild.
  home.activation.karabiner = lib.mkIf pkgs.stdenv.isDarwin (lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run ${pkgs.writeShellScript "karabiner-json" ''
      case "$(/usr/sbin/ioreg -r -c AppleHIDKeyboardEventDriverV2 -d 1 | /usr/bin/awk '/^\+-o/{b=0} /"Built-In" = Yes/{b=1} b && /"StandardType" = /{print $NF; exit}')" in
        1) type=iso ;; 2) type=jis ;; *) type=ansi ;;
      esac
      dir="$HOME/.config/karabiner"
      mkdir -p "$dir"
      ${pkgs.jq}/bin/jq --arg type "$type" '.profiles[].virtual_hid_keyboard.keyboard_type_v2 = $type' \
        ${../../config/karabiner/karabiner.json} > "$dir/karabiner.json.tmp"
      mv "$dir/karabiner.json.tmp" "$dir/karabiner.json"
    ''}
  '');

  # Zed on Linux: the nixpkgs build can't load Ubuntu's NVIDIA Vulkan driver
  # ("Failed to create surface"), so use the official installer (~/.local/bin/zed,
  # self-updating). Runs only when Zed is missing. macOS gets it from Homebrew.
  home.activation.installZed = lib.mkIf pkgs.stdenv.isLinux (lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -x "$HOME/.local/bin/zed" ]; then
      PATH="${lib.makeBinPath [ pkgs.curl pkgs.gnutar pkgs.gzip ]}:$PATH" \
        run ${pkgs.bash}/bin/sh -c "${pkgs.curl}/bin/curl -fsSL https://zed.dev/install.sh | sh"
    fi
  '');

  # Claude Code: official native installer (~/.local/bin/claude, self-updating)
  # on both macOS and Linux. Runs only when Claude Code is missing.
  home.activation.installClaude = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -x "$HOME/.local/bin/claude" ]; then
      PATH="${lib.makeBinPath [ pkgs.curl pkgs.coreutils ]}:$PATH" \
        run ${pkgs.bash}/bin/bash -c "${pkgs.curl}/bin/curl -fsSL https://claude.ai/install.sh | ${pkgs.bash}/bin/bash"
    fi
  '';

  # Caps Lock: tap → Esc, hold + key → Ctrl (X11 only; xcape doesn't work on Wayland)
  services.xcape = {
    enable = pkgs.stdenv.isLinux;
    mapExpression.Control_L = "Escape";
  };

  # ── GNOME desktop (Ubuntu) ──────────────────────────────────────────────────
  dconf.settings = lib.mkIf pkgs.stdenv.isLinux {
    "org/gnome/shell" = {
      favorite-apps = [ "google-chrome.desktop" "org.gnome.Nautilus.desktop" "snap-store_snap-store.desktop" "org.gnome.Settings.desktop" "ghostty_ghostty.desktop" "dev.zed.Zed.desktop" ];
    };
    "org/gnome/shell/extensions/dash-to-dock" = {
      dock-position     = "BOTTOM";
      extend-height     = false;   # centered, not full width
      dock-fixed        = false;   # auto-hide
      dash-max-icon-size = 64;
      show-mounts       = false;
      show-mounts-network = false;
    };
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme    = "Yaru-purple-dark";
      icon-theme   = "Yaru-purple";
    };
    "org/gnome/desktop/peripherals/mouse".natural-scroll = false;
    # Caps Lock acts as Ctrl (tap → Esc via xcape below)
    "org/gnome/desktop/input-sources".xkb-options = [ "ctrl:nocaps" ];
    "org/gnome/desktop/notifications".show-banners = false;   # Do Not Disturb
    "org/gnome/desktop/sound".event-sounds = false;           # no alert/notification sounds

    # Ghostty (snap) as default terminal: Ctrl+Alt+T opens it instead of gnome-terminal
    "org/gnome/desktop/default-applications/terminal".exec = "/snap/bin/ghostty";
    "org/gnome/settings-daemon/plugins/media-keys" = {
      terminal = [ ];
      custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/ghostty/" ];
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/ghostty" = {
      name    = "Ghostty";
      command = "/snap/bin/ghostty";
      binding = "<Primary><Alt>t";
    };
  };
}

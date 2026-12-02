{ pkgs, user, ... }: {
  system.stateVersion = 6;
  system.primaryUser = user.username;

  # Determinate manages the Nix daemon — disable nix-darwin's own management
  nix.enable = false;

  # Tell nix-darwin where the user lives so home-manager can resolve homeDirectory
  users.users.${user.username}.home = "/Users/${user.username}";

  # macOS key repeat
  system.defaults.NSGlobalDomain.ApplePressAndHoldEnabled = false;
  system.defaults.NSGlobalDomain.InitialKeyRepeat = 15;
  system.defaults.NSGlobalDomain.KeyRepeat = 2;

  # Hot corners
  system.defaults.dock.wvous-tl-corner = 2;  # Mission Control
  system.defaults.dock.wvous-tr-corner = 4;  # Desktop
  system.defaults.dock.wvous-bl-corner = 11; # Apps (Launchpad)
  system.defaults.dock.wvous-br-corner = 13; # Lock Screen

  # Dock icons don't bounce when an app wants attention (new message, finished
  # task, ...). nix-darwin has no typed option for this key, so it goes through
  # CustomUserPreferences. It still takes effect on switch: nix-darwin restarts
  # the Dock after writing defaults whenever any dock.* option is set (above).
  system.defaults.CustomUserPreferences."com.apple.dock".no-bouncing = true;

  # Scrolling: natural on the trackpad (one system setting for both), mice reversed by LinearMouse
  system.defaults.NSGlobalDomain."com.apple.swipescrolldirection" = true;

  # Dock: hidden until the pointer reaches it (no delay), no launch animation, no recent apps,
  # and spaces keep their order instead of following the most recently used one.
  # persistent-apps is the whole list of pinned apps: one pinned by hand lasts only until the
  # next switch, so pin it here instead. Obsidian and Chrome aren't installed by this config;
  # an app that's missing shows as a question mark until you install it or drop it here.
  system.defaults.dock.autohide = true;
  system.defaults.dock.autohide-delay = 0.0;
  system.defaults.dock.launchanim = false;
  system.defaults.dock.show-recents = false;
  system.defaults.dock.mru-spaces = false;
  system.defaults.dock.tilesize = 68;
  system.defaults.dock.persistent-apps = [
    "/Applications/Zed.app"
    "/Applications/Ghostty.app"
    "/Applications/Obsidian.app"
    "/Applications/Google Chrome.app"
    "/Applications/Skim.app"
  ];

  # Finder: hidden files and every extension shown, path bar, new windows open in ~, searches
  # stay in the current folder, no warning on changing an extension, ⌘Q quits it, and no disks
  # on the desktop. ShowRecentTags has no typed option.
  system.defaults.finder.AppleShowAllFiles = true;
  system.defaults.NSGlobalDomain.AppleShowAllExtensions = true;
  system.defaults.finder.ShowPathbar = true;
  system.defaults.finder.NewWindowTarget = "Home";
  system.defaults.finder.FXDefaultSearchScope = "SCcf";
  system.defaults.finder.FXEnableExtensionChangeWarning = false;
  system.defaults.finder.QuitMenuItem = true;
  system.defaults.finder.ShowExternalHardDrivesOnDesktop = false;
  system.defaults.finder.ShowRemovableMediaOnDesktop = false;
  system.defaults.CustomUserPreferences."com.apple.finder".ShowRecentTags = false;
  # No .DS_Store files on network shares and USB drives
  system.defaults.CustomUserPreferences."com.apple.desktopservices" = {
    DSDontWriteNetworkStores = true;
    DSDontWriteUSBStores = true;
  };

  # Windows: dark mode, no open/close animations, Ctrl+Cmd+drag moves a window from anywhere in
  # it, and macOS's own tiling (drag to an edge, ⌥ while dragging) stays off, leaving tiling to
  # a dedicated window manager such as Rectangle
  system.defaults.NSGlobalDomain.AppleInterfaceStyle = "Dark";
  system.defaults.NSGlobalDomain.NSAutomaticWindowAnimationsEnabled = false;
  system.defaults.NSGlobalDomain.NSWindowShouldDragOnGesture = true;
  system.defaults.WindowManager.EnableTilingByEdgeDrag = false;
  system.defaults.WindowManager.EnableTopTilingByEdgeDrag = false;
  system.defaults.WindowManager.EnableTilingOptionAccelerator = false;

  # Typing: no autocorrect
  system.defaults.NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;

  # Screenshots without the window shadow; battery percentage in the menu bar
  system.defaults.screencapture.disable-shadow = true;
  system.defaults.controlcenter.BatteryShowPercentage = true;

  # Skim inverse search: Cmd+Shift+click a line in a PDF jumps back to that
  # line in Zed. %file and %line are Skim's own placeholders (substituted
  # from the PDF's SyncTeX data) — not shell/Nix variables.
  system.defaults.CustomUserPreferences."net.sourceforge.skim-app.skim" = {
    SKTeXEditorCommand = "/opt/homebrew/bin/zed";
    SKTeXEditorArguments = "%file:%line";
  };

  # Register zsh as a valid login shell
  programs.zsh.enable = true;

  # Homebrew: Mac apps, and the command-line tools kept outside nixpkgs (Homebrew itself must
  # already be installed).
  # cleanup = "none": a switch never uninstalls anything, so Homebrew can hold more than these
  # lists name. "uninstall" would remove everything they miss, on every Mac that builds this
  # config.
  # Apps installed without brew are left alone; to bring one in without reinstalling it, adopt
  # it once before adding it here:
  #   brew install --cask --adopt <cask>
  # Adopting can fail for apps under macOS's App Management protection (Homebrew's `chgrp`
  # inside the bundle is refused); those stay manual and off this list, or the switch would try
  # to install over them.
  # A switch only installs what is missing: with upgrade off (the default) it never reinstalls or
  # upgrades what brew already has. The apps update themselves.
  homebrew = {
    enable = true;
    onActivation.cleanup = "none";
    casks = [
      "mactex" # Full TeX Live distribution (latexmk, pdflatex, ...): a multi-GB download
      "karabiner-elements" # Caps Lock → Esc/Ctrl (config: config/karabiner)
      "zed" # Editor (config: config/zed)
      "linearmouse" # Mouse-only scroll direction (config: config/linearmouse)
      "notunes" # Stops Music.app from launching on play/media keys
      "ghostty" # Terminal (config: config/ghostty)
      "skim" # PDF viewer with SyncTeX back to Zed (settings above)
      "codex" # OpenAI's coding agent CLI
      "copilot-cli" # GitHub Copilot CLI
      "font-sf-mono"
    ];
    brews = [
      # Docker without Docker Desktop: colima runs the VM, docker is only the client
      "colima"
      "docker"
      "docker-buildx"
      "docker-compose"
      "ffmpeg"
      "wget"
      "rsync" # rsync 3; macOS ships openrsync
      "arxiv_latex_cleaner" # Strips comments and unused files from a paper before arXiv upload
    ];
    # No masApps on purpose: App Store apps stay manual.
  };
}

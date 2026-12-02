{
  description = "nix-darwin + home-manager setup for macOS and Linux, Catppuccin Mocha throughout";

  inputs = {
    # 26.05 is the current stable release (Nov 2026). Move all three together to the next one.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    nix-darwin = {
      url = "github:LnL7/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-darwin, home-manager }:
  let
    # ── Make it yours ─────────────────────────────────────────────────────────
    # Everything personal lives in this block; the modules only read it from here. These are my
    # values: replace them with yours. Nothing here is secret, and it must stay that way: this
    # file is public and the Nix store is world-readable. Secrets (API keys, tokens) go in
    # ~/.zshenv.local, outside the repo.
    user = {
      # Your login name (`whoami`). ./install builds the outputs named after $USER, so they must match.
      username   = "dennis";
      # Git author, for every commit on every machine this config builds. GitHub's noreply
      # address (Settings → Emails) links commits to your account without publishing a real one.
      name       = "dennisrotondi";
      email      = "68972257+dennisrotondi@users.noreply.github.com";
      # Commit signing with SSH keys. null: commits aren't signed. A public key ("ssh-ed25519 AAAA..."):
      # the Mac signs with that key through 1Password, Linux with ~/.ssh/id_ed25519. Add the key to
      # GitHub as a *signing* key so commits show "Verified". Only ever the *public* half.
      signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDTbQM3a7BHnadC/Jx05Vv2zBk4pqYpt/cKrNCR182dr";
      # Where you cloned this repo, relative to your home. Several configs are live links into it
      # (see modules/home), so a move needs this changed and a rebuild.
      repo       = "nix-config";
    };

    homeFor = system: home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.${system};
      extraSpecialArgs = { inherit user; };
      modules = [ ./modules/home ];
    };
  in {
    # macOS: nix-darwin for the system, home-manager inside it for the user
    darwinConfigurations."${user.username}-macbook" = nix-darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      specialArgs = { inherit user; };
      modules = [
        ./modules/darwin
        home-manager.darwinModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit user; };
          home-manager.users.${user.username} = import ./modules/home;
        }
      ];
    };

    # Linux: standalone home-manager (no root required once Nix is installed)
    homeConfigurations."${user.username}" = homeFor "x86_64-linux";
    homeConfigurations."${user.username}-aarch64" = homeFor "aarch64-linux";
  };
}

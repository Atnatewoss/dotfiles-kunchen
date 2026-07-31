{
  description = "dotfiles";

  inputs = {
    # Use `github:NixOS/nixpkgs/nixpkgs-26.05-darwin` to use Nixpkgs 26.05.
    # The `-darwin` suffix is just the release branch name; it is the same
    # package set and works on Linux too.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # herdr isn't packaged in nixpkgs yet, so track it from its own flake.
    herdr.url = "github:ogulcancelik/herdr";
  };

  outputs = inputs@{ self, home-manager, nixpkgs, herdr, ... }:
    let
      # The one username line to change if this isn't your machine.
      # bootstrap.sh offers to rewrite this for you if your Linux username differs.
      user = "atnatewos";
      system = "x86_64-linux";
      # claude-code is proprietary, so allow unfree packages.
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      homeConfigurations."mint" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit user herdr; };
        modules = [ ./home.nix ];
      };
    };
}

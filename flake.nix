{
  description = "Ayo's dotfiles: macpro-m3 (MacBook Pro M3) with nix-darwin and home-manager";

  # Like guix/channels.scm on the T14s: every input is pinned in
  # flake.lock.  `nix flake update` moves the pins forward.
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nix-darwin,
      home-manager,
      ...
    }:
    let
      user = "ayo";
      # Where this repository is checked out on the Mac.
      dotfilesRoot = "/Users/${user}/dotfiles";
      specialArgs = { inherit inputs user dotfilesRoot; };
    in
    {
      # darwin-rebuild switch --flake ~/dotfiles#macpro-m3
      darwinConfigurations.macpro-m3 = nix-darwin.lib.darwinSystem {
        inherit specialArgs;
        modules = [
          ./nix/darwin.nix
          home-manager.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = specialArgs;
              users.${user} = import ./nix/home.nix;
            };
          }
        ];
      };
    };
}

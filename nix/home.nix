# Home configuration for ayo on macpro-m3 (the home-manager
# counterpart of guix/home.scm on the T14s).
{ user, ... }:
{
  imports = [
    ./modules/home/packages/dev.nix
    ./modules/home/packages/emacs.nix
    ./modules/home/services/dotfiles.nix
  ];

  home.username = user;
  home.homeDirectory = "/Users/${user}";

  programs.home-manager.enable = true;

  home.stateVersion = "26.11";
}

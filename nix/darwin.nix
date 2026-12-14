# System configuration for macpro-m3 (the nix-darwin counterpart of
# guix/system.scm on the T14s).
{ pkgs, user, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  # If Nix was installed with the Determinate Systems installer, it
  # manages the Nix daemon itself: set this to false.
  nix.enable = true;

  system.primaryUser = user;
  users.users.${user}.home = "/Users/${user}";

  # Keep zsh as the login shell and let nix-darwin put the Nix
  # profiles on PATH.
  programs.zsh.enable = true;

  fonts.packages = with pkgs; [
    monaspace
    jetbrains-mono
  ];

  system.stateVersion = 6;
}

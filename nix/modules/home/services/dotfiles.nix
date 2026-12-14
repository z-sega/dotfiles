# Link dotfiles into ~/.config (mirrors
# guix/modules/home/services/dotfiles.scm).
#
# Like Guix's local-file, `source = ../path` copies the file into the
# Nix store, so edits need a rebuild.  custom.el is the exception: it
# links to the checkout so Customize can write to it.
{ config, dotfilesRoot, ... }:
let
  repo = ../../../..;
in
{
  xdg.enable = true;

  xdg.configFile = {
    "emacs/early-init.el".source = repo + "/emacs/early-init.el";
    "emacs/init.el".source = repo + "/emacs/init.el";
    "emacs/modules" = {
      source = repo + "/emacs/modules";
      recursive = true;
    };
    "emacs/snippets" = {
      source = repo + "/emacs/snippets";
      recursive = true;
    };
    "emacs/custom.el".source =
      config.lib.file.mkOutOfStoreSymlink "${dotfilesRoot}/emacs/custom.el";
  };
}

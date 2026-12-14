# Development tools (mirrors guix/modules/home/packages/dev.scm, minus
# the Emacs packages, which live in ./emacs.nix).
{ pkgs, ... }:
let
  pythonPackages = with pkgs; [
    python3
    python3Packages.python-lsp-server
    black
  ];

  racketPackages = with pkgs; [ racket ];

  guilePackages = with pkgs; [ guile ];

  commonlispPackages = with pkgs; [ sbcl ];

  webPackages = with pkgs; [ prettier ];

  # Org LaTeX previews use dvisvgm (see init-core.el).  This replaces
  # Guix's emacs-org-texlive-collection.
  latexPackages = with pkgs; [
    (texliveSmall.withPackages (
      ps: with ps; [
        dvisvgm
        wrapfig
        capt-of
        ulem
      ]
    ))
  ];

  # Mail: notmuch to read, isync (mbsync) to fetch, msmtp to send.
  mailPackages = with pkgs; [
    notmuch
    isync
    msmtp
  ];

  devUtilityPackages = with pkgs; [
    gnupg
    pinentry_mac
    curl
    htop
    rlwrap
    ripgrep
    fd
    tree
    cmake
    gnumake
    git
    direnv
    # GNU coreutils with a g prefix (gls, ...) so they don't shadow the
    # BSD ones.  Dired uses gls for --group-directories-first.
    coreutils-prefixed
    # GNU sed as `sed', which Man needs.
    gnused
  ];
in
{
  home.packages =
    pythonPackages
    ++ racketPackages
    ++ guilePackages
    ++ commonlispPackages
    ++ webPackages
    ++ latexPackages
    ++ mailPackages
    ++ devUtilityPackages;
}

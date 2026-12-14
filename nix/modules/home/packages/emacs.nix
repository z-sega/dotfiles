# Emacs and every Emacs package (mirrors %emacs-packages in
# guix/modules/home/packages/dev.scm).  Versions are pinned by
# flake.lock, so there is no elpaca, straight or package.el.
#
# To add a package: add it to the list below, configure it with
# use-package in emacs/modules/init-*.el, then
#   darwin-rebuild switch --flake ~/dotfiles#macpro-m3
{ pkgs, ... }:
let
  # Not in nixpkgs/MELPA, so build it from a pinned commit (Guix has
  # it as emacs-ob-racket).
  ob-racket =
    epkgs:
    epkgs.trivialBuild {
      pname = "ob-racket";
      version = "0-unstable-2024-05-31";
      src = pkgs.fetchFromGitHub {
        owner = "hasu";
        repo = "emacs-ob-racket";
        rev = "c7b7eee58fcde2ad515b72288742e555e7ec7915";
        hash = "sha256-yv+PP1JyEvMxEToNbgDbgWih/GHdauwfYLzPaEPsEC8=";
      };
      # ob-racket finds its Racket runtime modules with `locate-library',
      # so they must sit next to ob-racket.el.
      postInstall = ''
        cp *.rkt $LISPDIR/
      '';
    };
in
{
  programs.emacs = {
    enable = true;
    # Emacs with the NS (Cocoa) UI.  pkgs.emacs-macport is the
    # alternative "Mac port" build with smoother scrolling.
    package = pkgs.emacs;
    extraPackages =
      epkgs: with epkgs; [
        # init.el
        use-package
        no-littering

        # init-macos.el
        osx-dictionary

        # init-core.el
        pinentry
        transient
        compat
        crux
        minions
        vertico
        orderless
        marginalia
        mct
        consult
        embark
        embark-consult
        org
        org-contrib
        org-sticky-header
        (ob-racket epkgs)
        org-download
        org-roam
        org-roam-ui
        org-pomodoro
        org-fragtog
        nov
        org-remark

        # init-appearance.el
        modus-themes
        ef-themes
        circadian
        ligature

        # init-completion.el
        corfu
        cape

        # init-file-management.el
        dirvish
        diredfl
        dired-preview

        # init-formatting.el
        blacken
        apheleia

        # init-dev.el
        flycheck
        nhexl-mode
        exec-path-from-shell
        expand-region
        which-key
        paredit
        rainbow-delimiters
        all-the-icons
        nerd-icons
        envrc
        vterm
        logview
        dape
        mmm-mode
        vue-mode
        yuck-mode
        rustic
        elm-mode
        haskell-mode
        tide
        csv-mode
        sly
        sly-quicklisp
        geiser
        geiser-guile
        racket-mode
        jinja2-mode
        pyvenv
        rg
        latex-extra

        # init-vc.el
        magit

        # init-ai.el
        gptel

        # init-messages.el
        notmuch

        # init-misc.el
        lorem-ipsum
        speed-type
        biblio
        nix-mode
        org-gcal
        ement

        # init-snippets.el
        yasnippet
        yasnippet-snippets

        # Tree-sitter grammars for the *-ts-mode remaps in init-dev.el
        treesit-grammars.with-all-grammars
      ];
  };
}

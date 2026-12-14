;;; init.el --- Init -*- lexical-binding: t; -*-
;;; package --- Summary

;;; Commentary:
;; Just my Emacs init (macpro-m3).
;;
;; Every package is installed and pinned by Nix (see
;; ../nix/modules/home/packages/emacs.nix and ../flake.lock), so there
;; is no package.el, elpaca or straight bootstrap here.  `use-package'
;; only configures packages that Nix already put on the `load-path'.

;;; Code:

;; Never let use-package try to download anything.
(setq use-package-always-ensure nil)

;; Force litter to XDG config directory
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backup/" user-emacs-directory))))

(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-save/" user-emacs-directory) t)))

(make-directory (expand-file-name "auto-save/" user-emacs-directory) t)

(require 'use-package)

(use-package no-littering)

(add-to-list 'load-path (expand-file-name "modules/" user-emacs-directory))
(require 'init-macos)
(require 'init-core)
(require 'init-appearance)
(require 'init-completion)
(require 'init-file-management)
(require 'init-formatting)
(require 'init-dev)
(require 'init-vc)
(require 'init-ai)
(require 'init-messages)
(require 'init-misc)
(require 'init-snippets)

;; Load saved customizations.  custom.el is symlinked (out of the Nix
;; store) to the dotfiles checkout, so Customize can still write to it.
(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)
;; Warn about unsaved customizations when emacs is killed
(add-hook 'kill-emacs-query-functions
          'custom-prompt-customize-unsaved-options)

(provide 'init)
;;; init.el ends here

;;; init-macos.el --- macOS -*- lexical-binding: t; -*-
;;; Commentary:
;; Settings that only make sense on the MacBook Pro (macpro-m3).

;;; Code:

;;; Keyboard: Command is Meta, Option is left alone for special characters.
(setq mac-option-key-is-meta nil
      mac-command-key-is-meta t
      mac-command-modifier 'meta
      mac-option-modifier nil)

;;; Emoji
(set-fontset-font t 'symbol
                  (font-spec :family "Apple Color Emoji")
                  nil 'prepend)

;;; Man: BSD sed does not understand the scripts Man uses.  Nix's
;; gnused installs GNU sed as `sed', ahead of /usr/bin on PATH, so the
;; default `Man-sed-command' ("sed") just works.

;;; Dictionary
(use-package osx-dictionary
  :bind ("C-c d" . osx-dictionary-search-word-at-point))

(defun zsega-macos-notify (title message)
  "Show a macOS notification with TITLE and MESSAGE."
  (start-process "macos-notify" nil "osascript" "-e"
                 (format "display notification %S with title %S sound name \"Glass\""
                         message title)))

(provide 'init-macos)
;;; init-macos.el ends here

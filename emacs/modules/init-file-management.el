;;; init-file-management.el --- File Management -*- lexical-binding: t; -*-
;;; Commentary:

;;; Code:
(require 'dired)

;; macOS ls has no --group-directories-first; use GNU ls (gls) from
;; Nix's coreutils-prefixed.
(setq insert-directory-program (or (executable-find "gls") "ls")
      dired-use-ls-dired t)
(setq dired-listing-switches "-al --group-directories-first")
(setf dired-kill-when-opening-new-dired-buffer t)
(setq delete-by-moving-to-trash t)
(setq dired-mouse-drag-files t)
(setq mouse-drag-and-drop-region-cross-program t)

(use-package dirvish
  :init
  (dirvish-override-dired-mode)
  :custom
  (dirvish-quick-access-entries ; It's a custom option, `setq' won't work
   '(("h" "~/"                          "Home")))
  :config
  ;; (dirvish-peek-mode)             ; Preview files in minibuffer
  ;; (dirvish-side-follow-mode)      ; similar to `treemacs-follow-mode'
  (setq dirvish-mode-line-format
        '(:left (sort symlink) :right (omit yank index)))
  (setq dirvish-attributes
    	'(all-the-icons file-time file-size collapse subtree-state vc-state git-msg))
  
  ;; open large directory (over 20000 files) asynchronously with `fd' command
  (setq dirvish-large-directory-threshold 20000)
  :bind ; Bind `dirvish-fd|dirvish-side|dirvish-dwim' as you see fit
  (("C-c f" . dirvish)
   :map dirvish-mode-map               ; Dirvish inherits `dired-mode-map'
   (";"   . dired-up-directory)        ; So you can adjust `dired' bindings here
   ("?"   . dirvish-dispatch)          ; [?] a helpful cheatsheet
   ("a"   . dirvish-setup-menu)        ; [a]ttributes settings:`t' toggles mtime, `f' toggles fullframe, etc.
   ("f"   . dirvish-file-info-menu)    ; [f]ile info
   ("o"   . dirvish-quick-access)      ; [o]pen `dirvish-quick-access-entries'
   ("s"   . dirvish-quicksort)         ; [s]ort flie list
   ("r"   . dirvish-history-jump)      ; [r]ecent visited
   ("l"   . dirvish-ls-switches-menu)  ; [l]s command flags
   ("v"   . dirvish-vc-menu)           ; [v]ersion control commands
   ("*"   . dirvish-mark-menu)
   ("y"   . dirvish-yank-menu)
   ("N"   . dirvish-narrow)
   ("^"   . dirvish-history-last)
   ("TAB" . dirvish-subtree-toggle)
   ("M-f" . dirvish-history-go-forward)
   ("M-b" . dirvish-history-go-backward)
   ("M-e" . dirvish-emerge-menu)))

(use-package diredfl
  :hook
  ((dired-mode . diredfl-mode)
   ;; highlight parent and directory preview as well
   (dirvish-directory-view-mode . diredfl-mode))
  :config
  (set-face-attribute 'diredfl-dir-name nil :bold t))

(use-package dired-preview
  :config
  (setq dired-preview-delay 3.0
	dired-preview-max-size (expt 2 20)
	dired-preview-ignored-extensions-regexp (concat "\\."
							"\\(gz\\|"
							"zst\\|"
							"tar\\|"
							"xz\\|"
							"rar\\|"
							"zip\\|"
							"iso\\|"
							"epub"
							"\\)"))
  (dired-preview-global-mode 1))

(provide 'init-file-management)
;;; init-file-management.el ends here

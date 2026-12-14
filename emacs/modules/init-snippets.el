;;; init-snippets.el --- Snippets -*- lexical-binding: t; -*-
;;; Commentary:

;;; Code:
(use-package yasnippet
  :config
  (setq yas-snippet-dirs
        (list (expand-file-name "snippets/" user-emacs-directory)))
  (yas-global-mode 1))

;; Installed by Nix; adds its own snippet directory to `yas-snippet-dirs'.
(use-package yasnippet-snippets
  :after yasnippet
  :config
  (yasnippet-snippets-initialize))

(provide 'init-snippets)
;;; init-snippets.el ends here

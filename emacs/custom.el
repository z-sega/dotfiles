(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:inherit nil :extend nil :stipple nil :inverse-video nil :box nil :strike-through nil :overline nil :underline nil :slant normal :weight regular :height 150 :width normal :foundry "nil" :family "TX-02"))))
 '(eshell-prompt ((t (:inherit modus-themes-prompt :weight bold))))
 '(gptel-response-highlight ((t (:extend t :background "linen"))))
 '(tooltip ((t (:background "#c9b9b0" :foreground "#000000" :family "Monaspace Neon")))))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(apheleia-formatters-respect-indent-level nil)
 '(apheleia-global-mode t)
 '(auth-source-save-behavior nil)
 '(css-indent-offset 2)
 '(global-hl-line-mode t)
 '(gptel-include-reasoning nil)
 '(js-indent-level 2)
 '(org-agenda-files
   '("~/RoamNotes/20250826002230-bills.org"
     "/Users/ayo/RoamNotes/20250918212615-medical.org"
     "/Users/ayo/RoamNotes/20250826085956-important.org"))
 '(org-remark-info-mode t)
 '(remote-file-name-inhibit-auto-save t)
 '(remote-file-name-inhibit-locks t)
 '(safe-local-variable-values
   '((eval put 'mailer-merge-common-variables 'racket-indent-function
	   #'begin)
     (python-shell-process-environment
      "DJANGO_SETTINGS_MODULE=app.settings")
     (python-shell-virtualenv-root . "./venv")
     (python-shell-extra-pythonpaths ".")
     (python-shell-process-environment
      "DJANGO_SETTINGS_MODULE=project.settings")))
 '(scroll-bar-mode nil)
 '(standard-indent 2)
 '(tool-bar-mode nil)
 '(vc-follow-symlinks nil)
 '(visible-bell t))
